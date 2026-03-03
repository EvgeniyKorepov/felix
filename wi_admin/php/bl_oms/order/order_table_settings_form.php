<?php

namespace bl_oms\order{
class order_table_settings_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'order_table', 'param' => 'order_table')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_table_settings_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'order_table', 'data' => $_POST['order_table'])));
	}

}}

?>
