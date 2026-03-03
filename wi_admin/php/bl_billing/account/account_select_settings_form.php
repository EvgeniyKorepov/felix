<?php

namespace bl_billing\account{
class account_select_settings_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'account_select', 'param' => 'account_select')));
		//
		$api->smarty->assign($api->get_priv(array('BL_BILLING.CUSTOMER_CONTACT.GET_LIST')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'account_select', 'data' => $_POST['account_select'])));
	}

}}

?>
