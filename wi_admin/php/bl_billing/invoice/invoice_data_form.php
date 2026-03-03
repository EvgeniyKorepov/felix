<?php

namespace bl_billing\invoice{
class invoice_data_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.INVOICE.GET');
		//
		$invoice_id= $_POST['invoice_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.invoice.get', array('id' => $invoice_id)));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_billing/invoice/invoice_data_form.tpl'));
	}


}}

?>
