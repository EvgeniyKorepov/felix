<?php

namespace bl_billing\report{
class invoice_history_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.REPORT.INVOICE_HISTORY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.admin.get'));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'invoice_history', 'param' => 'invoice_history')));
		//
		$api->smarty->assign('basic_contract', $api->exec('bl_billing.contract.get', array('customer_id' => '0'))['contract']);
		$api->smarty->assign($api->exec('bl_billing.pricelist.get', array('customer_id' => '0')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/invoice_history_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.REPORT.INVOICE_HISTORY');
		//
		$api->smarty->assign($api->exec('bl_billing.invoice.get', $_POST['invoice_history']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'invoice_type', 'account_type'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'invoice_history', 'param' => 'invoice_history')));
		//
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/invoice_history_result.tpl'));
	}

}}

?>
