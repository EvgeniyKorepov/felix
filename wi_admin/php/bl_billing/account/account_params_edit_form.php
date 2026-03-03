<?php

namespace bl_billing\account{
class account_params_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$account_id= $_POST['account_id'];
		$account_params_id= $_POST['account_params_id'];
		$module_name= $_POST['module_name'];
		//
		$api->smarty->assign('account_id', $account_id);
		$api->smarty->assign('account_params_id', $account_params_id);
		$api->smarty->assign('module_name', $module_name);
		//
		if ($account_params_id && $module_name != '')
		{// передаем параметры подключения для данного класса услуги
			$classname= $module_name."\\account_params";
			$funcname= 'API_get';
			$classname::$funcname($api);
		}
		$api->smarty->assign($api->exec('bl_billing.service_class.get', array('loaded' => '1', 'options' => '1')));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'account_type', 'id' => $_POST['account_type'])));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_params_edit_form.tpl'));
	}

	static function API_set($api)
	{
		// данный функционал реализуется в соответствующем модуле услуги
	}

	static function API_del($api)
	{
		// данный функционал реализуется в соответствующем модуле услуги
	}
}}

?>
