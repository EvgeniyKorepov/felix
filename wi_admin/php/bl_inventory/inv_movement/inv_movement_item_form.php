<?php

namespace bl_inventory\inv_movement{
class inv_movement_item_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		$inv_movement_item_id= $_POST['inv_movement']['id'];
		if ($inv_movement_item_id)
		{
			$api->smarty->assign($api->exec('bl_inventory.inv_movement_item.get', array('id' => $inv_movement_item_id)));
		}
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('sn_type'))));
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_movement/inv_movement_item_form.tpl'));
	}

}}

?>
