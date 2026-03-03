<?php

namespace bl_inventory\inv_item{
class inv_item
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		return array('data' => array_merge(
			$api->exec('bl_inventory.inv_item.get', $_POST['inv_item']),
			$api->exec('bl_inventory.settings.get', array('name' => array('location_type', 'sn_type')))
			));
	}

	static function API_set($api)
	{
		$inv_item_id= $_POST['inv_item']['id'];
		//
		$api->require_priv('BL_INVENTORY.INV_ITEM.SET');
		//
		if ($inv_item_id != 0)
			return array('data' => $api->exec('bl_inventory.inv_item.set', $_POST['inv_item']));
	}

}}

?>
