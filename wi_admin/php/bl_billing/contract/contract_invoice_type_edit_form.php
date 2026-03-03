<?php

namespace bl_billing\contract{
class contract_invoice_type_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.BASIC_CONTRACT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
		//
		return array('html' => $api->smarty->fetch('bl_billing/contract/contract_invoice_type_edit_form.tpl'));
	}

}}

?>
