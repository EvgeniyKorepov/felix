<?php
//
//	параметры предоставления услуги "SERVICE_NAME"
//
namespace service_megogo{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_megogo.service_params.get', array('service_id' => $_POST['service']['id'])));
	}

}}
?>
