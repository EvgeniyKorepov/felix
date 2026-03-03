<?php

namespace bl_billing\discount{
class discount_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.GET');
		//
		$discount_id= $_POST['discount']['id'];
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('billing_period_unit'))));
		//
		//
		if ($_POST['component'] == 'discount_params')
		{
			$discount= $api->exec('bl_billing.discount.get', array('id' => $discount_id))['discount'];
			if ($discount_id == 0) {
				$discount['discount_class_id']= $_POST['discount']['discount_class_id'];
			}
			$api->smarty->assign('discount', $discount);
			$api->smarty->assign($api->exec('bl_billing.discount_payment_type.get', array('discount_id' => $discount_id)));
			$discount_class= $api->exec('bl_billing.discount_class.get', array('id' => $_POST['discount']['discount_class_id']))['discount_class'];
			if ($discount_class)
			{
				// получаем информацию о параметрах услуги
//				$classname= $discount_class['module_name']."\\discount_params";
//				$funcname= 'API_get';
//				$classname::$funcname($api);
				//
				return array('html' => $api->smarty->fetch($discount_class['module_name'].'/discount_params/discount_params.tpl'));
			}
			return array('html' => '');
		}
		//
		$discount= $api->exec('bl_billing.discount.get', array('id' => $discount_id))['discount'];
		if ($discount_id == 0) {
			$discount['discount_group_id']= $_POST['discount']['discount_group_id'];
		}
		$api->smarty->assign('discount', $discount);
		$api->smarty->assign($api->exec('bl_billing.discount_payment_type.get', array('discount_id' => $discount_id)));
		$api->smarty->assign($api->exec('bl_billing.discount_class.get', array('loaded' => '1')));
		$api->smarty->assign($api->exec('bl_billing.discount_group.get'));
		//
		if ($_POST['discount']['id'] != 0)
		{
			$module_name= $api->smarty->getTemplateVars('discount')['discount_class']['module_name'];
			if ($module_name)
			{
				// получаем информацию о параметрах скидки
//				$classname= $module_name."\\discount_params";
//				$funcname= 'API_get';
//				$classname::$funcname($api);
			}
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/discount/discount_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$discount_id= $_POST['discount']['id'];
		//
		$discount_id
			?$api->require_priv('BL_BILLING.DISCOUNT.SET')
			:$api->require_priv('BL_BILLING.DISCOUNT.NEW');
		//
		$result= $api->exec('bl_billing.discount.set', $_POST['discount']);
		if (!$discount_id) $discount_id= $result['discount']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.discount.get', array('id' => $discount_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.DEL');
		//
		return array('data' => $api->exec('bl_billing.discount.del', $_POST['discount']));
	}

	static function API_copy($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.NEW');
		//
		$result= $api->exec('bl_billing.discount.copy', $_POST['discount']);
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.discount.get', array('id' => $result['discount']['id']))));
	}

}}

?>
