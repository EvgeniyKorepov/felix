<?php
//
//	информация о подключенной услуге "SERVICE_NAME"
//
namespace service_moovi{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$api->smarty->assign($api->exec('service_moovi.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id)));
		$api->smarty->assign($api->exec('service_moovi.tariff.get'));
		$api->smarty->assign($api->exec('service_moovi.moovi_config.get'));
		//
	}
}}
?>
