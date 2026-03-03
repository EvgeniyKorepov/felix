<?php

namespace bl_billing\account{
class account_billing_period_form
{

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.BILLING_PERIOD.SET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if ($_POST['account_select'])
		{
			$_POST['account_select']['limit_offset']= 0; // применяем изменения ко всей выборке, а не к одной странице
			$_POST['account_select']['limit_rows']= 0;
			$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['account_select']));
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_billing_period_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.BILLING_PERIOD.SET');
		//
		return array('data' => $api->exec('bl_billing.billing_period.set', $_POST['billing_period']));
	}

}}


?>
