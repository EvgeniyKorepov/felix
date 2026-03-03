<?php
//
//	параметры предоставления услуги "Пользовательская услуга"
//
namespace service_custom{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_custom.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_custom.custom_handler.get'));
	}

}}
?>
