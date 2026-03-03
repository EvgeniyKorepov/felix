<?php

namespace bl_billing\payment{
class payment_edit_form
{
	const PAY_IN= 	1; // пополнение ЛС
	const PAY_OUT= 	-1; // списание с ЛС
	//
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.payment.get', $_POST['payment']));
		$oper= $api->smarty->getTemplateVars('payment')['oper'];
		$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => $oper, 'get_data' => 1)));
		$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('customer_id' => $_POST['payment']['customer_id'])));
		$api->smarty->assign($api->exec('bl_billing.account.get', array('customer_id' => $_POST['payment']['customer_id'])));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type', 'receipt_status'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/payment/payment_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$_POST['payment']['id']
			?$api->require_priv('BL_BILLING.PAYMENT.SET')
			:(($_POST['payment']['oper'] == self::PAY_IN)
				?$api->require_priv('BL_BILLING.PAYMENT.NEW_PAY_IN')
				:$api->require_priv('BL_BILLING.PAYMENT.NEW_PAY_OUT'));
		//
		if (array_key_exists('payment', $_POST) && array_key_exists('sum', $_POST['payment'])) {
			$sum= $_POST['payment']['sum'];
			$sum= preg_replace('/,/', '.', $sum); // заменяем запятую на точку
			$sum= preg_replace('/[^0-9\.+-]+/', '', $sum); // удаляем все "нецифры"
			$_POST['payment']['sum']= $sum;
		}
		//
		return array('data' => $api->exec('bl_billing.payment.set', $_POST['payment']));

	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.DEL');
		//
		return array('data' => $api->exec('bl_billing.payment.del', $_POST['payment']));
	}

	static function API_undel($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.DEL');
		//
		return array('data' => $api->exec('bl_billing.payment.undel', $_POST['payment']));
	}

}}

?>
