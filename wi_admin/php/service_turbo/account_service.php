<?php
//
//	информация о подключенной услуге "Альтернативное ограничение скорости"
//
namespace service_turbo{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$api->smarty->assign($api->exec('service_turbo.settings.get', array('name' => array('on_condition', 'off_condition'))));
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class', 'service_inet_traffic_join'))));
		//
		$api->smarty->assign($api->exec('service_turbo.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id)));
		$api->smarty->assign($api->exec('bl_billing.pricelist.get'));
		//
	}
}}
?>
