<?php

namespace bl_oms\order{
class order_duplicates_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		$api->smarty->assign('admin_settings_order_table',$api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'order_table', 'param' => 'order_table'))['admin_settings']['order_table']);
		//
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_duplicates_form.tpl'));
	}

	static function API_check($api)
	{
		$api->require_priv('BL_OMS.ORDER.NEW');
		//
		$address_building_id= $_POST['order']['address']['building_id'];
		$address_number= $_POST['order']['address']['number'];
		if ($address_building_id)
		{
			return array('data' => $api->exec('bl_oms.order.get', array('address_building_id' => $address_building_id, 'address_number' => $address_number)));
		}
		else
		{
			return array('data' => array('errno' => '0'));
		}
	}


}}

?>
