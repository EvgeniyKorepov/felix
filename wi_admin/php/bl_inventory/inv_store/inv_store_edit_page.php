<?php

namespace bl_inventory\inv_store{
class inv_store_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_STORE.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_store.get', $_POST['inv_store']));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_store/inv_store_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$inv_store_id= $_POST['inv_store']['id'];
		//
		$inv_store_id
			?$api->require_priv('BL_INVENTORY.INV_STORE.SET')
			:$api->require_priv('BL_INVENTORY.INV_STORE.NEW');
		//
		$result= $api->exec('bl_inventory.inv_store.set', $_POST['inv_store']);
		if (!$inv_store_id) $inv_store_id= $result['inv_store']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_inventory.inv_store.get', array('id' => $inv_store_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_INVENTORY.INV_STORE.DEL');
		//
		return array('data' => $api->exec('bl_inventory.inv_store.del', $_POST['inv_store']));
	}

}}

?>
