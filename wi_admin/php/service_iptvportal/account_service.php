<?php
//
//	информация о подключенной услуге "IPTV Портал"
//
namespace service_iptvportal{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$account_service_info= $api->exec('service_iptvportal.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id));
		$api->smarty->assign($account_service_info);
		$api->smarty->assign($api->exec('service_iptvportal.iptvportal_config.get'));
		$api->smarty->assign($api->exec('service_iptvportal.sprofile.get', array('iptvportal_config_id' => $account_service_info['iptvportal_config_id'])));
	}

	static function API_del_terminal($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.SET');
		//
		return array('data' => $api->exec('service_iptvportal.terminal.del', $_POST));
	}

}}
?>
