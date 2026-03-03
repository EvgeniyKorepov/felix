<?php
//
//	параметры предоставления услуги "Softline"
//
namespace service_softline{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_softline.service_params.get', array('service_id' => $_POST['service']['id'])));
	}

}}
?>
