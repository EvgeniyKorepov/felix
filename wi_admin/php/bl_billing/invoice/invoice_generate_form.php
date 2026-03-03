<?php

namespace bl_billing\invoice{
class invoice_generate_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.INVOICE.GENERATE');
		//
		$customer_id= $_POST['invoice_generate']['customer_id'];
		if ($customer_id)
		{
			$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => $customer_id)));
			$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('customer_id' => $customer_id)));
			$api->smarty->assign($api->exec('bl_billing.account.get', array('customer_id' => $customer_id)));
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_type'))));
			$api->smarty->assign('customer_id', $customer_id);
			$api->smarty->assign($api->exec('bl_billing.invoice_type.get', array('customer_id' => $customer_id)));
		}
		else {
			$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/invoice/invoice_generate_form.tpl'));
	}

	//
	static function API_generate($api)
	{
		$api->require_priv('BL_BILLING.INVOICE.GENERATE');
		//
		return array('data' => $api->exec('bl_billing.invoice.generate', $_POST['invoice_generate']));
	}

	//
	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.INVOICE.DEL');
		//
		return array('data' => $api->exec('bl_billing.invoice.del', array('id' => $_POST['invoice']['id'])));
	}
}}

?>
