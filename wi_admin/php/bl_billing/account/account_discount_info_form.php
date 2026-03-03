<?php

namespace bl_billing\account{
class account_discount_info_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_DISCOUNT.INFO');
		//
		$account_id= $_POST['account_id'];
		$discount_id= $_POST['discount_id'];
		$account_discount_id= $_POST['account_discount_id'];
		// получаем общую информацию о подключенной скидке
		$api->smarty->assign($api->exec('bl_billing.account_discount.get', array('id' => $account_discount_id)));
		// получаем общую информацию о скидке
		$api->smarty->assign($api->exec('bl_billing.discount.get', array('id' => $discount_id)));
		$module_name= $api->smarty->getTemplateVars('discount')['discount_class']['module_name'];
		if ($module_name)
		{
			// получаем детальную информацию по скидке
			$classname= $module_name."\\account_discount";
			$funcname= 'API_get';
			$classname::$funcname($api);
			//
			$api->smarty->assign('win_id', $api->win_id());
		}
		// получаем название валюты лицевого счета
		$api->smarty->assign($api->exec('bl_billing.account.get', array('id' => $account_id)));
		$personal_account_id= $api->smarty->getTemplateVars('account')['personal_account_id'];
		$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('id' => $personal_account_id)));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_discount_info_form.tpl'));
	}
}}

?>
