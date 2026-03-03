<?php

namespace bl_inventory\inv_item_type{
class inv_item_type_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_item_type_group.get', $_POST['inv_item_type_group']));
		$api->smarty->assign('inv_item_type_group_', $api->exec('bl_inventory.inv_item_type_group.get')['inv_item_type_group']);
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item_type/inv_item_type_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$inv_item_type_group_id= $_POST['inv_item_type_group']['id'];
		//
		$inv_item_type_group_id
			?$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.SET')
			:$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.NEW');
		//
		$result= $api->exec('bl_inventory.inv_item_type_group.set', $_POST['inv_item_type_group']);
		if (!$inv_item_type_group_id) $inv_item_type_group_id= $result['inv_item_type_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_inventory.inv_item_type_group.get', array('id' => $inv_item_type_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_inventory.inv_item_type_group.del', $_POST['inv_item_type_group']));
	}


}}

?>
