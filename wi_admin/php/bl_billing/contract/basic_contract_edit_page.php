<?php

namespace bl_billing\contract{
class basic_contract_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.BASIC_CONTRACT.GET');
		$contract_id= $_POST['contract']['id'];
		//
		//
		$api->smarty->assign($api->exec('bl_billing.contract.get', $_POST['contract']));
		if ($contract_id)
			$api->smarty->assign('contract_invoice_type', $api->exec('bl_billing.invoice_type.get', array('contract_id' => $contract_id))['invoice_type']);
		$api->smarty->assign($api->exec('bl_billing.pricelist.get'));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array(
			'customer_type', 'account_type', 'personal_account_type', 'currency', 'contract_template'))));
		//
		$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
		//
		return array('html' => $api->smarty->fetch('bl_billing/contract/basic_contract_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$contract_id= $_POST['contract']['id'];
		//
		$contract_id
			?$api->require_priv('BL_BILLING.BASIC_CONTRACT.SET')
			:$api->require_priv('BL_BILLING.BASIC_CONTRACT.NEW');
		//
		$result= $api->exec('bl_billing.contract.set', $_POST['contract']);
		if (!$contract_id) $contract_id= $result['contract']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.contract.get', array('id' => $contract_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.BASIC_CONTRACT.DEL');
		//
		return array('data' => $api->exec('bl_billing.contract.del', $_POST['contract']));
	}

}}

?>
