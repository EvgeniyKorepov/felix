<?php
//
//	управление услугой "Обещанный платеж"
//
namespace service_promised_payment{
class account_service_attach_form
{
	static function get($api)
	{
		//
		// рассчитываем доступную сумму обещанного платежа
		$api->smarty->assign($api->exec('service_promised_payment.promised_payment.get',
			array('id' => '0',
				'account_id' => $_POST['account_id'],
				'service_id' => $_POST['service_id'],
				'tariff_id' => $_POST['tariff_id'],
				'options' => array('skip_checks' => '1')
			)));
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', array('id' => $_POST['account_id'])));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('service_promised_payment/account_service/account_service_attach_form.tpl'));
	}

}}
?>
