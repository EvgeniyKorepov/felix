<?php

namespace bl_billing\report{
class summary_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.REPORT.SUMMARY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.report.get_std',
				array(
					'customer_dynamics' => array('current_year_by_month', 'previous_year_by_month'),
					'payment_dynamics' => array('current_year_by_month', 'previous_year_by_month'),
					'customer_summary' => '1',
					'payment_summary' => '1'
			)));

		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/summary_form.tpl'));
	}

}}

?>
