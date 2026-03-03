<?php
//
//	параметры предоставления услуги "Microimpuls"
//
namespace service_microimpuls{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_microimpuls.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_microimpuls.tariff.get'));
	}

}}
?>
