<?php

namespace bl_billing\account{
class account_tariff_change_form
{

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.TARIFF_CHANGE');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$tariff_group_id= $_POST['tariff_group_id'];
		$account_id= $_POST['account_id'];
		//
		$account= $api->exec('bl_billing.account.get', array(
			'id' => $account_id,
			'result' => array('account', 'account.contract', 'account.account_tariff', 'account.account_tariff.next_tariff')
			))['account'];
		$tariff_id= $account['account_tariff']['tariff_id'];
		$api->smarty->assign($api->exec('bl_billing.tariff_transition.get', array('from_tariff_id' => $tariff_id)));
		$api->smarty->assign('account', $account);
		//
		if (isset($tariff_group_id))
		{
			if ($tariff_group_id) $api->smarty->assign($api->exec('bl_billing.tariff_group.get', array('id' => $tariff_group_id)));
			$api->smarty->assign($api->exec('bl_billing.tariff.get', array('tariff_group_id' => $tariff_group_id)));
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
			return array('html' => $api->smarty->fetch('bl_billing/account/account_tariff_change_page.tpl'));
		}
		//
		$pricelist_id= $account['pricelist_id']; // получаем id прайс-листа соответствующего учетной записи
		$api->smarty->assign($api->exec('bl_billing.pricelist_tariff.get', array('pricelist_id' => $pricelist_id)));
		//
		$api->smarty->assign($api->exec('bl_billing.tariff_group.get', array('tree' => '1', 'result' => 'tariff_group')));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_tariff_change_form'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_tariff_change_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.TARIFF_CHANGE');
		//
		if ($_POST['tariff_change_mode'] == 'change_now')
		{
			return array('data' => $api->exec('bl_billing.account.tariff_change',
				array(
					'account_id' => $_POST['account_id'],
					'tariff_id' => $_POST['tariff_id'],
					'options' => $_POST['options']
				)));
		}
		else
		{
			return array('data' => $api->exec('bl_billing.account.set',
				array(
					'id' => $_POST['account_id'],
					'next_tariff_id' => $_POST['tariff_id'],
					'options' => $_POST['options']
				)));
		}
	}

}}


?>
