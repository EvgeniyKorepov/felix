<?php

namespace service_phone\pricelist{
class pricelist_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_PHONE.PRICELIST.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('service_phone.pricelist_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('service_phone/pricelist/pricelist_catalog_form.tpl'));
	}


}}

?>
