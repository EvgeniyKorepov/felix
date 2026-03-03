<?php

namespace bl_inventory\inv_movement{
class inv_movement_select_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'inv_movement_select', 'param' => 'inv_movement_select')));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_movement/inv_movement_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'inv_movement_select', 'data' => $_POST['inv_movement_select'])));
	}

}}

?>
