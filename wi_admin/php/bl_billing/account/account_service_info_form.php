<?php

namespace bl_billing\account{
class account_service_info_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_SERVICE.INFO');
		//
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		// получаем общую информацию об услуге
		$api->smarty->assign($api->exec('bl_billing.service.get', array('id' => $service_id)));
		$module_name= $api->smarty->getTemplateVars('service')['service_class']['module_name'];
		if ($module_name)
		{
			// получаем детальную информацию по услуге
			$classname= $module_name."\\account_service";
			$funcname= 'API_get';
			$classname::$funcname($api);
			//
			$api->smarty->assign('win_id', $api->win_id());
		}
		return array('html' => $api->smarty->fetch('bl_billing/account/account_service_info_form.tpl'));
	}
}}

?>
