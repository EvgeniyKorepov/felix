<?php

namespace bl_billing\account{
class account_service_attach_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_SERVICE.ATTACH');
		//
		// отображаем параметры подключения специфичные для услуги
		//
		$service= $api->exec('bl_billing.service.get', array('id' => $_POST['service_id']));
		$api->smarty->assign($service);
		// если переопределен обработчик подключения услуги, вызываем его
		$module_name= $service['service']['service_class']['module_name'];
		if ($module_name)
		{
			if (@include_once($module_name.'/account_service_attach_form.php'))
			{
				$classname= $module_name."\\account_service_attach_form";
				$funcname= 'get';
				if (method_exists($classname, $funcname))
				{
					return $classname::$funcname($api);
				}
			}
		}

		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_service_attach_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_SERVICE.ATTACH');
		//
		return array('data' => $api->exec('bl_billing.account_service.attach',
				array(
					'account_id' => $_POST['account_id'],
					'tariff_id' => $_POST['tariff_id'],
					'service_id' => $_POST['service_id'],
					'options' => $_POST['options']
				)));
	}

}}

?>
