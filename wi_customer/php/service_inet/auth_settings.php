<?php

namespace service_inet{
class auth_settings
{
	const MODULE_NAME= 'service_inet';
	//
	static function API_info($api)
	{
		$account_id= $api->session->account['id'];
		// получаем статус применения настроек
		$result= @$api->exec('bl_customer_portal.session.get', array('session_uid' => $api->session->uid, 'id' => 'auth_settings_status'));
		$auth_settings_status= $result['auth_settings_status'];
		//
		if ($_POST['method'] == 'do_setup' && $auth_settings_status != '1')
		{
			$status= 0;
			//
			$result= @$api->exec('bl_customer_portal.session.get', array('session_uid' => $api->session->uid, 'id' => 'auth_settings'));
			if ($result['errno'] === '0')
			{// данные найдены в кэше
				$params= $result['auth_settings']['params'];
				if ($params) {
					// получаем информацию о параметрах подключения к услуге "Интернет"
					$account_params= $api->exec('service_inet.account_params.get', array('account_id' => $account_id))['account_params'][0];
					if ($account_params) {
						// выбираем параметры подключения к оборудованию
						$connection_data= [];
						foreach ($params as $name => $value) {
							if (strpos($name, 'connection_') === 0) {
								$name_= str_replace('connection_', '', $name);
								$connection_data[$name_]= $value;
								unset($params[$name]); // убираем параметр подключения к оборудованию из параметров подключения к услуге
							}
						}
						if ($connection_data) {
							$connection= $api->session->account['connection'];
							if ($connection) {
								$connection_id= $connection['id'];
								$connection_type= $connection['connection_type'];
								$api->exec('cat_connection.connection.set',
									array('id' => $connection_id, 'data' => $connection_data, 'connection_type' => $connection_type,
										'remove_missing' => '0', 'force' => '1'));
							}
						}
						// объединяем старые и новые параметры
						$new_params= array_merge($account_params['params'], $params);
						// сохраняем
						$api->exec('service_inet.account_params.set', array('id' => $account_params['id'], 'params' =>  $new_params));
						//
						$status= 1;
						//
						$api->exec('bl_customer_portal.session.set',
							array('session_uid' => $api->session->uid, 'id' => 'auth_settings_status', 'data' => '1'));
						//
						$auth_settings_status= 1;
						//
						// закрываем гостевую сессию (если есть)
						if ($params['guest_session_id']) {
							$api->exec('agent_radius.service_inet.close_session', array('session_id' => $params['guest_session_id']));
						}
					}
				}
			}
			//
			$api->smarty->assign('status', $status);
		}

		// получаем информацию о параметрах подключения к услуге "Интернет"
		$account_params= $api->exec('service_inet.account_params.get', array('account_id' => $account_id))['account_params'][0];
		$scheme_id= $account_params['scheme_id'];
		$service_inet_scheme= $api->exec('service_inet.settings.get', array('name' => 'service_inet_scheme', 'id' => $scheme_id))['service_inet_scheme'];
		//
		$do_setup= 0; // флаг разрешения автоматической настройки
		$message= ''; // код сообщения
		//
		// проверяем что IP с которого подключился абонент является гостевым
		@$ip= $_SERVER['REMOTE_ADDR'];
		if ($ip && $auth_settings_status != '1') {
			//
			$service_inet_session= [];
			$dhcp_lease= [];
			//
			$service_inet_session= $api->exec('service_inet.session.get', array('session_type' => '3', 'framed_ip' => $ip))['service_inet_session'];
			if (!$service_inet_session) {
				$dhcp_lease= $api->exec('cat_subnet.dhcp_lease.get', array('guest' => '1', 'ip' => $ip))['dhcp_lease'];
			}
			// если IP - гостевой, проверяем: разрешена ли самостоятельная настройка подключения (абонентом)
			if ($service_inet_session || $dhcp_lease) {
				if ($service_inet_scheme['autoconnect'] && in_array('by_customer', $service_inet_scheme['autoconnect'])) {
					// разрешаем автоматическую настройку
					$do_setup= 1;
					// получаем новые параметры
					$params= ['scheme_id' => $scheme_id, 'params' => $account_params['params']];
					if ($service_inet_session) $params['session_id']= $service_inet_session[0]['id'];
					if ($dhcp_lease) $params['lease_id']= $dhcp_lease[0]['id'];
					$new_account_params['params']= $api->exec('service_inet.account_params.get_from_guest', $params)['account_params'];
					$api->smarty->assign('new_account_params', $new_account_params);
					// сохраняем новые(изменяемые) параметры подключения в кэше
					if ($params['session_id']) {
						$new_account_params['params']['guest_session_id']= $params['session_id'];
					}
					$api->exec('bl_customer_portal.session.set',
						array('session_uid' => $api->session->uid, 'id' => 'auth_settings', 'data' => $new_account_params));
				}
				else {
					$api->smarty->assign('guest_params', ['params' => ['ip' => $ip]]);
					// отображаем сообщение
					$message= 'contact_support';
				}
			}
		}
		//
		$api->smarty->assign('do_setup', $do_setup);
		$api->smarty->assign('message', $message);
		$api->smarty->assign('account_params', $account_params);
		$api->smarty->assign('service_inet_scheme', $service_inet_scheme);

		//
		return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/auth_settings.tpl'));
	}

}}

?>
