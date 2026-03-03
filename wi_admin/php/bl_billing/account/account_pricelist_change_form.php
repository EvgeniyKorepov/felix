<?php

namespace bl_billing\account{
class account_pricelist_change_form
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
		$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => '0', 'pricelist' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_pricelist_change_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.SET');
		//
		$accounts= $_POST['accounts'];
		$pricelist_id= $_POST['pricelist_id'];
		//
		$result= array('errno' => '-1');
		if ($accounts)
			foreach ($accounts as $id)
			{
				$result= $api->exec('bl_billing.account.set', array('id' => $id, 'pricelist_id' => $pricelist_id));
			}
		//
		return array('data' => $result);
	}


}}


?>
