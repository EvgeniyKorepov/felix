<?php

namespace bl_billing\report{
class customer_dynamics_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.REPORT.CUSTOMER_DYNAMICS');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_type', 'account_type'))));
		$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => '0')));
		$api->smarty->assign($api->exec('bl_billing.pricelist.get', array('customer_id' => '0')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/customer_dynamics_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.REPORT.CUSTOMER_DYNAMICS');
		//
		$api->smarty->assign($api->exec('bl_billing.report.customer_dynamics.get', $_POST['report']));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/customer_dynamics_result.tpl'));
	}

}}

?>
