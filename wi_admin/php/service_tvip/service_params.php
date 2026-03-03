<?php
//
//	параметры предоставления услуги "SERVICE_NAME"
//
namespace service_tvip{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_tvip.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_tvip.tvip_config.get'));
		$api->smarty->assign($api->exec('service_tvip.tariff.get'));
	}

}}
?>
