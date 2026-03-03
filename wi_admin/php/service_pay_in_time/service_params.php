<?php
//
//	параметры предоставления услуги "Своевременный платеж"
//
namespace service_pay_in_time{
class service_params
{
	static function API_get($api)
	{
		$service_id= $_POST['service']['id'];
		//
		if ($service_id)
		{
			$api->smarty->assign($api->exec('service_pay_in_time.limit.get', array('service_id' => $service_id)));
			//
			$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class'))));
		}
	}

}}
?>
