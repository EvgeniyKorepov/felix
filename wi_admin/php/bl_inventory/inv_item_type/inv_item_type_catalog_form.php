<?php

namespace bl_inventory\inv_item_type{
class inv_item_type_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_item_type_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item_type/inv_item_type_catalog_form.tpl'));
	}

}}

?>
