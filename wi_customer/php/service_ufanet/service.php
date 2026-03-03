<?php


namespace service_ufanet{
class service
{
	const MODULE_NAME= 'service_ufanet';
	//
	static function attach($api)
	{
		$service_id= $_POST['service_id'];
		$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
		$method= $_POST['method'];
		//
		switch($method)
		{
			case 'attach': // переопределяем метод 'attach'
			{
				// Подключаем Ufanet
				$account_id= $api->session->account['id'];
				$account_service_id= $api->exec('bl_billing.account_service.attach',
					array('account_id' => $account_id, 'service_id' => $service_id,	'tariff_id' => $tariff_id,
						// передаем номер телефона
						'options' => array('phone' => $_POST['phone'])
					))['account_service']['id'];
				$_POST['account_service_id']= $account_service_id;
				//
				$api->smarty->assign('service_attach', '1');
				//
				$api->smarty->assign('attached_service', $api->smarty->getTemplateVars('service'));
				//
				$api->session->reload(); // перезагружаем данные сессии
				//
				//return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
				return array('action_id' => '.account.service.info'); //
			}
			case 'cancel':
			{
				return;
			}
			default:
			{
				$account_id= $api->session->account['id'];
				$api->smarty->assign($api->exec('service_ufanet.account_params.get', array('account_id' => $account_id)));
				$api->smarty->assign($api->exec('service_ufanet.settings.get', array('name' => 'phone_format')));
				//
				$service_params= $api->exec('service_ufanet.service_params.get', array('service_id' => $service_id))['service_params'];
				$api->smarty->assign('service_params', $service_params);
				$account= $api->exec('bl_billing.account.get', array('id' => $account_id))['account'];
				$connection_id= $account['connection_id'];
				if ($connection_id) {
					$connection= $api->exec('cat_connection.connection.get', array('id' => $connection_id))['connection'];
					if ($connection['address']) {
						$building_id= $connection['address']['building_id'];
						if ($building_id) {
								$ufanet_config_id= $service_params['ufanet_config_id'];
								if ($ufanet_config_id != '') {
									$api->smarty->assign($api->exec('service_ufanet.address_match.get', array(
										'building_id' => $building_id,
										'ufanet_config_id' => $ufanet_config_id
									)));
								}
						}
					}
				}
				//
				return;
			}
			//
		}
		//
		return;
	}

	//
	static function info($api)
	{
		$account_service_id= $_POST['account_service_id'];
		$service_id= $_POST['service_id'];
		$method= $_POST['method'];
		//
		switch($method)
		{
			default:
			{
				if (!empty($account_service_id))
				{// услуга уже подключена
					$account_id= $api->session->account['id'];
					$api->smarty->assign($api->exec('bl_billing.account_service.get', array('id' => $account_service_id, 'account_id' => $account_id)));
					$api->smarty->assign($api->exec('service_ufanet.account_params.get', array('account_id' => $account_id)));
					//
					$api->smarty->assign($api->exec('service_ufanet.service_params.get', array('service_id' => $service_id)));
				}
				else
				{// услуга еще не подключена
					//
					$account_id= $api->session->account['id'];
					$service_params= $api->exec('service_ufanet.service_params.get', array('service_id' => $service_id))['service_params'];
					$api->smarty->assign('service_params', $service_params);
					$account= $api->exec('bl_billing.account.get', array('id' => $account_id))['account'];
					$connection_id= $account['connection_id'];
					if ($connection_id) {
						$connection= $api->exec('cat_connection.connection.get', array('id' => $connection_id))['connection'];
						if ($connection['address']) {
							$building_id= $connection['address']['building_id'];
							if ($building_id) {
									$ufanet_config_id= $service_params['ufanet_config_id'];
									if ($ufanet_config_id != '') {
										$api->smarty->assign($api->exec('service_ufanet.address_match.get', array(
											'building_id' => $building_id,
											'ufanet_config_id' => $ufanet_config_id
										)));
									}
							}
						}
					}
					//
				}
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
