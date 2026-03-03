<?php

namespace bl_billing\billing_scheme{
class billing_scheme_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.BILLING_SCHEME.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.billing_scheme.get', $_POST['billing_scheme']));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array(
			'billing_scheme_type', 'billing_period_type', 'billing_period_unit',
			'charge_period_type', 'charge_period_unit', 'charge_method',
			'recalc_method', 'shortage_action', 'charge_tariff'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/billing_scheme/billing_scheme_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$billing_scheme_id= $_POST['billing_scheme']['id'];
		//
		$billing_scheme_id
			?$api->require_priv('BL_BILLING.BILLING_SCHEME.SET')
			:$api->require_priv('BL_BILLING.BILLING_SCHEME.NEW');
		//
		$result= $api->exec('bl_billing.billing_scheme.set', $_POST['billing_scheme']);
		if (!$billing_scheme_id) $billing_scheme_id= $result['billing_scheme']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.billing_scheme.get', array('id' => $billing_scheme_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.BILLING_SCHEME.DEL');
		//
		return array('data' => $api->exec('bl_billing.billing_scheme.del', $_POST['billing_scheme']));
	}

	static function API_copy($api)
	{
		$api->require_priv('BL_BILLING.BILLING_SCHEME.NEW');
		//
		$result= $api->exec('bl_billing.billing_scheme.copy', $_POST['billing_scheme']);
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.billing_scheme.get', array('id' => $result['billing_scheme']['id']))));
	}

}}

?>
