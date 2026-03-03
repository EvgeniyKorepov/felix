<?php
//
//	параметры предоставления услуги "SERVICE_NAME"
//
namespace service_forpost{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_forpost.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_forpost.forpost_config.get'));
	}

}}
?>
