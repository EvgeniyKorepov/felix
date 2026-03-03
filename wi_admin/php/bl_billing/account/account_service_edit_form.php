<?php

namespace bl_billing\account{
class account_service_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_SERVICE.ATTACH');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$account_id= $_POST['account']['id'];
		if ($account_id)
		{
			$api->smarty->assign($api->exec('bl_billing.account.get', array('id' => $account_id)));
			$tariff_id= $api->smarty->getTemplateVars('account')['account_tariff']['tariff']['id'];

			if ($tariff_id)	$api->smarty->assign($api->exec('bl_billing.tariff_service.get', array('tariff_id' => $tariff_id)));
			$api->smarty->assign($api->exec('bl_billing.account_service.get', array('account_id' => $account_id)));
			$api->smarty->assign($api->exec('bl_billing.account_discount.get', array('account_id' => $account_id)));
			$api->smarty->assign($api->exec('bl_billing.service_group.get', array('result' => 'service_group', 'tariff_service_group' => '1')));
			$api->smarty->assign($api->exec('bl_billing.discount_group.get', array('tree' => '1')));
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_service_edit_form.tpl'));
	}

	static function API_set($api)
	{
	}

}}

?>
