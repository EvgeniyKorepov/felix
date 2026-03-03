<?php

namespace bl_billing\customer{
class customer_select_settings_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'customer_select')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'customer_select', 'data' => $_POST['customer_select'])));
	}

}}

?>
