<?php
//
//	параметры предоставления услуги "SERVICE_NAME"
//
namespace service_moovi{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_moovi.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_moovi.moovi_config.get'));
		$api->smarty->assign($api->exec('service_moovi.tariff.get'));
	}

}}
?>
