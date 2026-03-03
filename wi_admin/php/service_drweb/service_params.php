<?php
//
//	параметры предоставления услуги "Антивирус Dr.Web"
//
namespace service_drweb{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_drweb.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_drweb.tariff_group.get'));
	}

}}
?>
