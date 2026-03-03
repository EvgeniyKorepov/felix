<?php
//
//	параметры предоставления услуги "SERVICE_NAME"
//
namespace service_iptvportal{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_iptvportal.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_iptvportal.iptvportal_config.get'));
		$api->smarty->assign($api->exec('service_iptvportal.package.get'));
		$api->smarty->assign($api->exec('service_iptvportal.sprofile.get'));
	}

}}
?>
