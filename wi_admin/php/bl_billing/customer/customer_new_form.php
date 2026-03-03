<?php

namespace bl_billing\customer{
class customer_new_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.NEW');
		//
		$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => '0')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_new_form.tpl'));
	}


}}

?>
