<?php
//
//	параметры предоставления услуги "Телефон"
//
namespace service_phone{
class service_params
{
	static function API_get($api)
	{
		$service_id= $_POST['service']['id'];
		//
//		if ($service_id)
		{
			$api->smarty->assign($api->exec('service_phone.service_params.get', array('service_id' => $service_id)));
			$api->smarty->assign($api->exec('service_phone.service_pricelist.get', array('service_id' => $service_id)));
			$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'call_direction')));
		}
	}

}}
?>
