<?php

namespace bl_billing\report{
class pay_out_history_settings_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'pay_out_history', 'param' => 'pay_out_history')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/pay_out_history_settings_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'pay_out_history', 'data' => $_POST['pay_out_history'])));
	}

}}

?>
