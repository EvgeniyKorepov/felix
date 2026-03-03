<?php

namespace bl_inventory\inv_movement{
class inv_movement_form
{
	//
	static function API_get_new_incoming($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.NEW/INCOMING');
		//
		$_POST['movement_type']= 'incoming';
		$api->smarty->assign($_POST);
		//
		return self::API_get($api);
	}
	//
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		$inv_movement_id= $_POST['inv_movement']['id'];
		//
		if ($inv_movement_id)
		{
			$api->smarty->assign($api->exec('bl_inventory.inv_movement.get', array('id' => $inv_movement_id)));
			$api->smarty->assign($api->exec('bl_inventory.inv_movement_item.get', array('inv_movement_id' => $inv_movement_id)));
			$api->smarty->assign($api->exec('bl_inventory.inv_document.get', array('inv_movement_id' => $inv_movement_id)));

			$inv_movement= $api->smarty->getTemplateVars('inv_movement');
			if ($inv_movement['src_location_type'] == '0') $api->smarty->assign('movement_type', 'incoming');
		}
		//
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('location_type', 'inv_document_type', 'sn_type'))));
		$api->smarty->assign($api->exec('bl_inventory.inv_store.get'));
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_movement/inv_movement_form.tpl'));
	}
	//
	static function API_set($api)
	{
		$inv_movement_id= $_POST['inv_movement']['id'];
		//
		$inv_movement_id
			?$api->require_priv('BL_INVENTORY.INV_MOVEMENT.SET')
			:($_POST['inv_movement']['src_location_type']
				?$api->require_priv('BL_INVENTORY.INV_MOVEMENT.NEW')
				:$api->require_priv('BL_INVENTORY.INV_MOVEMENT.NEW/INCOMING'));
		//
		$_POST['inv_movement']['admin_id']= $api->admin_id;
		return array('data' => $api->exec('bl_inventory.inv_movement.set', $_POST['inv_movement']));
	}
	//
	static function API_get_work_order($api)
	{
		$api->require_any_priv(array('BL_INVENTORY.INV_MOVEMENT.NEW', 'BL_INVENTORY.INV_DOCUMENT.GET'));
		//
		return array('data' => $api->exec('bl_oms.work_order.get', array('id' => $_POST['work_order_id'])));
	}
	//
	static function API_del($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.DEL');
		//
		return array('data' => $api->exec('bl_inventory.inv_movement.del', array('id' => $_POST['inv_movement']['id'])));
	}

}}

?>
