<?php
//
//	параметры предоставления услуги "SERVICE_NAME"
//
namespace service_ufanet{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_ufanet.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_ufanet.ufanet_config.get'));
	}

}}
?>
