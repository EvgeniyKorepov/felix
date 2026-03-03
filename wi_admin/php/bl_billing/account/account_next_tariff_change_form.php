<?php

namespace bl_billing\account{
class account_next_tariff_change_form
{

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.SET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$_POST['account_select']['limit_offset']= 0; // применяем изменения ко всей выборке, а не к одной странице
		$_POST['account_select']['limit_rows']= 0;
		$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['account_select']));
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('tree' => '1'))); // дерево тарифов
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_next_tariff_change_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.SET');
		//
		$accounts= $_POST['accounts'];
		$next_tariff_id= $_POST['next_tariff_id'];
		//
		$result= array('errno' => '-1');
		if ($accounts)
			foreach ($accounts as $id)
			{
				$result= $api->exec('bl_billing.account.set', array('id' => $id, 'next_tariff_id' => $next_tariff_id, 'check_next_tariff_pricelist' => 0));
			}
		//
		return array('data' => $result);
	}


}}


?>
