<?php

namespace bl_billing\report{
class pay_in_history_settings_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'pay_in_history', 'param' => 'pay_in_history')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/pay_in_history_settings_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'pay_in_history', 'data' => $_POST['pay_in_history'])));
	}

}}

?>
