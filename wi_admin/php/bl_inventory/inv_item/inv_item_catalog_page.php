<?php

namespace bl_inventory\inv_item{
class inv_item_catalog_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_item_type.get', $_POST['inv_item_type']));
		$api->smarty->assign($api->exec('bl_inventory.inv_item.get', $_POST['inv_item']));
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('sn_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_catalog_page.tpl'));
	}

}}

?>
