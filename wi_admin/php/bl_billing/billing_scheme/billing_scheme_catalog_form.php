<?php

namespace bl_billing\billing_scheme{
class billing_scheme_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.BILLING_SCHEME.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.billing_scheme.get'));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'billing_scheme_type')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/billing_scheme/billing_scheme_catalog_form.tpl'));
	}

}}

?>
