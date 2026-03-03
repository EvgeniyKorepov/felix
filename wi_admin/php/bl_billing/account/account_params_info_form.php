<?php

namespace bl_billing\account{
class account_params_info_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$account_params_id= $_POST['account_params_id'];
		$module_name= $_POST['module_name'];
		//
		$api->smarty->assign('account_params_id', $account_params_id);
		$api->smarty->assign('module_name', $module_name);
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if ($account_params_id && $module_name != '')
		{// передаем параметры подключения для данного класса услуги
			$classname= $module_name."\\account_params";
			$funcname= 'API_get_ext_info';
			return $classname::$funcname($api);
		}
	}

}}

?>
