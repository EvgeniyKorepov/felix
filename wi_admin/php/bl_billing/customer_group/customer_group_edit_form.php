<?php

namespace bl_billing\customer_group{
class customer_group_edit_form
{

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if ($_POST['customer_id']) {
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $_POST['customer_id'])));
			$api->smarty->assign($api->exec('bl_billing.customer_group.get', array('extra_group' => '0')));
			$api->smarty->assign('customer_extra_group', $api->exec('bl_billing.customer_group.get', array('extra_group' => '1'))['customer_group']);
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_group/customer_group_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.SET');
		//
		return array('data' => $api->exec('bl_billing.customer.set', $_POST['customer']));
	}

}}


?>
