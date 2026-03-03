<?php

namespace bl_oms\order{
class order_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.order_type.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_oms.order_status.get'));
		$api->smarty->assign($api->exec('bl_oms.order_ad.get'));
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('tree' => '1')));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'order_select', 'param' => 'order_select')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.order.get', $_POST['order_select']));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'order_select', 'param' => 'order_select')));
		return array('html' => $api->smarty->fetch('bl_oms/order/order_select_result.tpl'));
	}

}}

?>
