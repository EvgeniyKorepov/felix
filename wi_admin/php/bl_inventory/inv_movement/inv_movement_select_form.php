<?php

namespace bl_inventory\inv_movement{
class inv_movement_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('location_type'))));
		$api->smarty->assign($api->exec('bl_inventory.inv_store.get'));
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'inv_movement_select', 'param' => 'inv_movement_select')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_movement/inv_movement_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_movement.get', $_POST['inv_movement_select']));
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('location_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'inv_movement_select', 'param' => 'inv_movement_select')));
		return array('html' => $api->smarty->fetch('bl_inventory/inv_movement/inv_movement_select_result.tpl'));
	}

}}

?>
