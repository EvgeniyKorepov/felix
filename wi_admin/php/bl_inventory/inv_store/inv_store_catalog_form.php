<?php

namespace bl_inventory\inv_store{
class inv_store_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_STORE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_store.get'));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_store/inv_store_catalog_form.tpl'));
	}

}}

?>
