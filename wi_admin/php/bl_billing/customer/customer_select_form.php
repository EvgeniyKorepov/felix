<?php

namespace bl_billing\customer{
class customer_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'customer_type')));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'customer_select')));
		$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => 'connection_type')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.customer.get', $_POST['customer_select']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'customer_type')));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'customer_select')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_select_result.tpl'));
	}

}}

?>
