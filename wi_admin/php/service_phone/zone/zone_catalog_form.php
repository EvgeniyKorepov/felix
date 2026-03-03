<?php

namespace service_phone\zone{
class zone_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_PHONE.ZONE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('service_phone.zone.get'));
		//
		return array('html' => $api->smarty->fetch('service_phone/zone/zone_catalog_form.tpl'));
	}


}}

?>
