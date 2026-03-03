<?php

namespace bl_oms\work_order{
class work_order_select_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'work_order_select', 'param' => 'work_order_select')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/work_order/work_order_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'work_order_select', 'data' => $_POST['work_order_select'])));
	}

}}

?>
