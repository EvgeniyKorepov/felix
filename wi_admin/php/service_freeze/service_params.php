<?php
//
//	параметры предоставления услуги "Заморозка"
//
namespace service_freeze{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_freeze.service_params.get', array('service_id' => $_POST['service']['id'])));
	}

}}
?>
