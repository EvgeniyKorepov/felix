<?php

namespace bl_oms\order{
class order_select_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'order_select', 'param' => 'order_select')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'order_select', 'data' => $_POST['order_select'])));
	}

}}

?>
