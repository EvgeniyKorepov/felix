<?php

namespace cat_subnet{
class subnet_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('cat_subnet.subnet_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('cat_subnet/subnet_catalog_form.tpl'));
	}
}}

?>
