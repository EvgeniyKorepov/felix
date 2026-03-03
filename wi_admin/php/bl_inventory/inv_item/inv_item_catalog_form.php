<?php

namespace bl_inventory\inv_item{
class inv_item_catalog_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_item_type_group.get', array('tree' => '1')));
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_catalog_form.tpl'));
	}


}}

?>
