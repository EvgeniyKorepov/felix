<?php

namespace bl_inventory\inv_item{
class inv_item_info_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_info_form.tpl'));
	}


}}

?>
