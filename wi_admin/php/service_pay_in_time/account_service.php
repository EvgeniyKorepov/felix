<?php
//
//	информация о подключенной услуге "Своевременный платеж"
//
namespace service_pay_in_time{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class'))));
		$api->smarty->assign($api->exec('service_pay_in_time.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id)));
		//
	}
}}
?>
