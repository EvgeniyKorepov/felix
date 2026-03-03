<?php

namespace cat_address{
class address_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign('address_tree', $api->exec('cat_address.building.get', ['tree' => '1']));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('cat_address/address_catalog_form.tpl'));
	}


}}

?>
