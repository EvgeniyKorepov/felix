<?php

namespace bl_billing\report{
class invoice_batch_settings_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'invoice_batch', 'param' => 'invoice_batch')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/invoice_batch_settings_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'invoice_batch', 'data' => $_POST['invoice_batch'])));
	}

}}

?>
