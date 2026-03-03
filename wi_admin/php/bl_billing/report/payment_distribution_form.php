<?php

namespace bl_billing\report{
class payment_distribution_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.REPORT.PAYMENT_DISTRIBUTION');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.payment_type.get'));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/payment_distribution_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.REPORT.PAYMENT_DISTRIBUTION');
		//
		$api->smarty->assign($api->exec('bl_billing.report.payment_distribution.get', $_POST['report']));
		$api->smarty->assign($api->exec('bl_billing.payment_type.get'));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/payment_distribution_result.tpl'));
	}

}}

?>
