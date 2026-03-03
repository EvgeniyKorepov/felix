<?php

namespace bl_billing\report{
class invoice_batch_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.REPORT.INVOICE_BATCH');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('invoice_batch_status'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/invoice_batch_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.REPORT.INVOICE_BATCH');
		//
		$api->smarty->assign($api->exec('bl_billing.invoice_batch.get', $_POST['invoice_batch']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('invoice_batch_status'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'invoice_batch', 'param' => 'invoice_batch')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/invoice_batch_result.tpl'));
	}

}}

?>
