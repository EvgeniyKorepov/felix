<?php

namespace service_phone\service_pricelist{
class service_pricelist_edit_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'call_direction')));
		$api->smarty->assign($api->exec('service_phone.pricelist.get', array('currency' => $_POST['service_pricelist']['currency'])));
		$api->smarty->assign($api->exec('service_phone.service_pricelist.get', $_POST['service_pricelist']));
		//
		return array('html' => $api->smarty->fetch('service_phone/service_pricelist/service_pricelist_edit_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('service_phone.service_pricelist.set', $_POST['service_pricelist']));
	}

	static function API_del($api)
	{
		return array('data' => $api->exec('service_phone.service_pricelist.del', $_POST['service_pricelist']));
	}

}}

?>
