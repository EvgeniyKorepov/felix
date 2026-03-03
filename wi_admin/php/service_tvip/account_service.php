<?php
//
//	информация о подключенной услуге "SERVICE_NAME"
//
namespace service_tvip{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$api->smarty->assign($api->exec('service_tvip.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id)));
		$api->smarty->assign($api->exec('service_tvip.tariff.get', array('tvip_config_id' => $api->smarty->getTemplateVars('tvip_config_id'))));
		$api->smarty->assign($api->exec('service_tvip.tvip_config.get'));
		//
	}
}}
?>
