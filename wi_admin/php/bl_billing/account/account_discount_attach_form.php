<?php

namespace bl_billing\account{
class account_discount_attach_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_DISCOUNT.ATTACH');
		//
		// отображаем параметры подключения специфичные для скидки
		//
		$discount= $api->exec('bl_billing.discount.get', array('id' => $_POST['discount_id']));
		$api->smarty->assign($discount);
		// если переопределен обработчик подключения скидки, вызываем его
		$module_name= $discount['discount']['discount_class']['module_name'];
		if ($module_name)
		{
			if (@include_once($module_name.'/account_discount_attach_form.php'))
			{
				$classname= $module_name."\\account_discount_attach_form";
				$funcname= 'get';
				if (method_exists($classname, $funcname))
				{
					return $classname::$funcname($api);
				}
			}
		}

		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_discount_attach_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_DISCOUNT.ATTACH');
		//
		return array('data' => $api->exec('bl_billing.account_discount.attach',
				array(
					'account_id' => $_POST['account_id'],
					'discount_id' => $_POST['discount_id']
				)));
	}

}}

?>
