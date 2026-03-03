<?php

namespace bl_billing\payment{
class payment_discount_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.GET');
		//
		$payment_id= $_POST['payment_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.payment_discount.get', array('payment_id' => $payment_id)));
		$api->smarty->assign($api->exec('bl_billing.payment.get', array('id' => $payment_id, 'deleted' => '')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_billing/payment/payment_discount_form.tpl'));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.DISCOUNT_DEL');
		//
		return array('data' => $api->exec('bl_billing.payment_discount.del', $_POST['payment_discount']));
	}


}}

?>
