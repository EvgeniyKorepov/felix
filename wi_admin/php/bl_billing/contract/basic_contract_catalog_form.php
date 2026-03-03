<?php

namespace bl_billing\contract{
class basic_contract_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.BASIC_CONTRACT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => '0', 'pricelist' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/contract/basic_contract_catalog_form.tpl'));
	}

}}

?>
