<?php

namespace bl_inventory\inv_movement{
class inv_movement_item
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		return array('data' => $api->exec('bl_inventory.inv_movement_item.get', array('id' => $_POST['inv_movement_item_id'])));
	}
	//
	static function API_set($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.SET');
		//
		return array('data' => $api->exec('bl_inventory.inv_movement_item.set', $_POST['inv_movement_item']));
	}
	//
	static function API_del($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.DEL');
		//
		return array('data' => $api->exec('bl_inventory.inv_movement_item.del', array('id' => $_POST['inv_movement_item_id'])));
	}

}}

?>
