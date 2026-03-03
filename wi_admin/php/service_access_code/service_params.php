<?php
//
//	параметры предоставления услуги "Коды доступа"
//
namespace service_access_code{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_access_code.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_access_code.access_code_group.get'));
	}

}}
?>
