<?php

namespace cat_phone{
class phone_number_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_PHONE.PHONE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('cat_phone.phone_number_group.get'));
		//
		return array('html' => $api->smarty->fetch('cat_phone/phone_number_catalog_form.tpl'));
	}
}}

?>
