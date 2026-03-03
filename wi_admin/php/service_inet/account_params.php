<?php
//
//	параметры подключения к услуге "Интернет" для учетной записи
//
namespace service_inet{
class account_params
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$account_params_id= $_POST['account_params_id'] + 0;
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('service_inet.account_params.get', array('id' => $account_params_id)));
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => 'service_inet_scheme')));
		$api->smarty->assign('account_id', $account_id);
		//
		$module= $api->exec('module.get')['module'];
		if ($module['cat_ippool']) {
			$api->smarty->assign($api->exec('cat_ippool.ippool_group.get', array('tree' => '1')));
		}
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', array('id' => $account_id, 'result' => 'account.connection')));
		$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => 'connection_type')));
		//
		return array('html' => $api->smarty->fetch('service_inet/account_params/account_params.tpl'));
	}

	static function API_get_ext_info($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$account_params_id= $_POST['account_params_id'] + 0;
		//
		$api->smarty->assign($api->exec('service_inet.account_params.get', array('id' => $account_params_id, 'ext_info' => '1')));
		//$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => 'service_inet_scheme')));
		//
		return array('html' => $api->smarty->fetch('service_inet/account_params/account_params_ext_info.tpl'));
	}

	static function API_get_defaults($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		return array('data' => $api->exec('service_inet.account_params.get_defaults', array('account_id' => $_POST['account_id'], 'scheme_id' => $_POST['scheme_id'])));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.SET');
		//
		$connection_id= $_POST['connection_id'];
		$connection_type= $_POST['connection_type'];
		$data= $_POST['connection'];
		if ($data) {
			$api->exec('cat_connection.connection.set',
				array('id' => $connection_id, 'data' => $data, 'connection_type' => $connection_type, 'remove_missing' => '0', 'force' => '1'));
		}
		//
		// закрываем гостевую сессию при применении параметров из гостевой сессии
		//
		/*
		$guest_session_id= $_POST['guest_session_id'];
		$service_inet= $_POST['service_inet'];
		if ($guest_session_id && $service_inet) {
			$api->exec('agent_radius.service_inet.close_session', array('session_id' => $guest_session_id));
		}
		*/
		// закомментировано ... не имеет смысла закрывать гостевую сессию, т.к. она сразу поднимается снова (до применения сетевых настроек у абонента)
		// пока решается через атрибут "Session-Timeout" для гостевой сессии

		//
		return array('data' => $api->exec('service_inet.account_params.set', $_POST['service_inet']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.DEL');
		//
		return array('data' => $api->exec('service_inet.account_params.del', $_POST['service_inet']));
	}

}}
?>
