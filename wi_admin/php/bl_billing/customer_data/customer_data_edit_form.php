<?php

namespace bl_billing\customer_data{
class customer_data_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $_POST['customer_data']['customer_id'])));
		$api->smarty->assign($api->exec('bl_billing.customer_group.get', array('extra_group' => '0')));
		$api->smarty->assign('customer_extra_group', $api->exec('bl_billing.customer_group.get', array('extra_group' => '1'))['customer_group']);
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_type', 'autofill'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_data/customer_data_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$customer_id= $_POST['customer']['id'];
		//
		$customer_id
			?$api->require_priv('BL_BILLING.CUSTOMER.SET')
			:$api->require_priv('BL_BILLING.CUSTOMER.NEW');
		//
		return array('data' => $api->exec('bl_billing.customer.set', $_POST['customer']));
	}

}}

?>
