<?php
//
//	параметры предоставления услуги "Альтернативное ограничение скорости"
//
namespace service_turbo{
class service_params
{
	static function API_get($api)
	{
		$service_id= $_POST['service']['id'];
		//
		if ($service_id)
		{
			$api->smarty->assign($api->exec('service_turbo.limit.get', array('service_id' => $service_id)));
			//
			$api->smarty->assign($api->exec('service_turbo.settings.get', array('name' => array('on_condition', 'off_condition'))));
			$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class', 'service_inet_traffic_join'))));
			$api->smarty->assign($api->exec('bl_billing.pricelist.get'));
		}
	}

}}
?>
