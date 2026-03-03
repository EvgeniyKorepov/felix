<?php

namespace bl_billing\payment{
class payment_table_settings_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'payment_table', 'param' => 'payment_table')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/payment/payment_table_settings_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'payment_table', 'data' => $_POST['payment_table'])));
	}

}}

?>
