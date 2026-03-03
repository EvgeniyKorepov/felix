<?php
//
//	параметры предоставления услуги "SERVICE_NAME"
//
namespace service_smotreshka{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_smotreshka.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_smotreshka.smotreshka_config.get'));
		$api->smarty->assign($api->exec('service_smotreshka.channels.get'));
	}

}}
?>
