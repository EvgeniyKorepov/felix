<?php

namespace bl_billing\discount{
class discount_payment_type_form
{
	const PAY_OUT=  -1; // списание с ЛС

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.discount_payment_type.get', $_POST['discount_payment_type']));
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('tree' => '1'))); // дерево тарифов
		$api->smarty->assign($api->exec('bl_billing.service_class.get', array('loaded' => '1')));
		$api->smarty->assign($api->exec('bl_billing.service_group.get', array('tree' => '1'))); // дерево услуг
		$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => self::PAY_OUT)));
		//
		return array('html' => $api->smarty->fetch('bl_billing/discount/discount_payment_type_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.SET');
		//
		return array('data' => $api->exec('bl_billing.discount_payment_type.set', $_POST['discount_payment_type']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.SET');
		//
		return array('data' => $api->exec('bl_billing.discount_payment_type.del', $_POST['discount_payment_type']));
	}
}}

?>
