<?php

namespace bl_inventory\inv_movement{
class inv_movement_search_customer_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		//$inv_movement_id= $_POST['inv_movement']['id'];
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_movement/inv_movement_search_customer_form.tpl'));
	}
	//
	static function API_get_customer($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		return array('data' => $api->exec('bl_billing.customer.get', $_POST['customer_search']));
	}
	//
	static function API_get_customer_from_order($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.GET');
		//
		if ($_POST['order_id'] > 0)
		{
			$order= $api->exec('bl_oms.order.get', array('id' => $_POST['order_id']))['order'];
			if ($order)	return array('data' => $api->exec('bl_billing.customer.get', array('id' => $order['customer_id'])));
		}
	}
	//
}}

?>
