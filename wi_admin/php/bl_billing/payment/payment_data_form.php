<?php

namespace bl_billing\payment{
class payment_data_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.GET');
		//
		$payment_id= $_POST['payment_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.payment.get', array('id' => $payment_id, 'deleted' => '')));
		$api->smarty->assign($api->exec('bl_billing.receipt.get', array('payment_id' => $payment_id)));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array(
			'name' => 'payment_data',
			'id' => $api->smarty->getTemplateVars('payment')['payment_type_id'])));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'receipt_status', 'receipt_type'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_billing/payment/payment_data_form.tpl'));
	}


}}

?>
