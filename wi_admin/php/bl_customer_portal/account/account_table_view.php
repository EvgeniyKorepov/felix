<?php

namespace bl_customer_portal\account{
class account_table_view
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');

		$api->smarty->assign($api->exec('bl_customer_portal.account.get', array('customer_id' => $_POST['customer']['id'])));
		$api->smarty->assign($api->exec('bl_billing.account.get', array('customer_id' => $_POST['customer']['id'])));
		//
		$api->smarty->assign($api->exec('bl_customer_portal.settings.get', array('name' => 'account_active')));
		$api->smarty->assign($api->exec('bl_customer_portal.settings.get', array('name' => 'profile', 'param' => 'name')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'account_type')));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/account/account_table_view.tpl'));
	}


}}

?>
