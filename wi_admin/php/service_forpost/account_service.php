<?php
//
//	информация о подключенной услуге "SERVICE_NAME"
//
namespace service_forpost{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$api->smarty->assign($api->exec('service_forpost.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id)));
		$api->smarty->assign($api->exec('service_forpost.forpost_config.get'));
		//
	}
}}
?>
