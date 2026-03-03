<?php
//
//	параметры предоставления услуги "Интернет"
//
namespace service_inet{
class service_params
{
	static function API_get($api)
	{
		$service_id= $_POST['service']['id'];
		//
		if ($service_id)
		{
			$api->smarty->assign($api->exec('service_inet.limit.get', array('service_id' => $service_id)));
			//
			$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array(
				'service_inet_limit_type', 'service_inet_traffic_class', 'service_inet_overlimit_action', 'service_inet_traffic_join'))));
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		}
	}

}}
?>
