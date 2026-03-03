<?php
//
//	информация о подключенной услуге "Microimpuls"
//
namespace service_microimpuls{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$api->smarty->assign($api->exec('service_microimpuls.account_service.info',
			array('account_id' => $account_id, 'service_id' => $service_id)));
		$api->smarty->assign($api->exec('service_microimpuls.tariff.get'));
		//
	}
}}
?>
