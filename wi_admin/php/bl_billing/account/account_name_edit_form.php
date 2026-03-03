<?php

namespace bl_billing\account{
class account_name_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['account']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'account_type')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_name_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.SET');
		//
		return array('data' => $api->exec('bl_billing.account.set', $_POST['account']));
	}
}}

?>
