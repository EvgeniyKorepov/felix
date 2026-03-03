<?php

namespace bl_inventory\inv_item{
class inv_item_search_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		// получаем список загруженных модулей
		$api->smarty->assign($api->exec('module.get'));
		//
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('sn_type'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_search_form.tpl'));
	}

	static function API_search($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		$_POST['inv_item_search']['limit_offset']= 0;
		$_POST['inv_item_search']['limit_rows']= 10;
		$api->smarty->assign($api->exec('bl_inventory.inv_item.get', $_POST['inv_item_search']));
		//
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('location_type', 'sn_type'))));
		//
		if ($module['bl_billing'])
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_search_result.tpl'));
	}

}}

?>
