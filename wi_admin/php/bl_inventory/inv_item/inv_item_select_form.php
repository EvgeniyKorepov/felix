<?php

namespace bl_inventory\inv_item{
class inv_item_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('location_type'))));
		$api->smarty->assign($api->exec('bl_inventory.inv_store.get'));
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'inv_item_select', 'param' => 'inv_item_select')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_item.get', $_POST['inv_item_select']));
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('location_type', 'sn_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'inv_item_select', 'param' => 'inv_item_select')));
		//
		if ($module['bl_billing'])
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_select_result.tpl'));
	}

}}

?>
