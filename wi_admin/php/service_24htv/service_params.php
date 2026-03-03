<?php
//
//	параметры предоставления услуги "24часаТВ"
//
namespace service_24htv{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_24htv.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_24htv.packet.get', array('base_packets' => '1')));
	}

}}
?>
