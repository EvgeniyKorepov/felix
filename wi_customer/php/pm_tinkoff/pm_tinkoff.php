<?php


namespace pm_tinkoff{
class pm_tinkoff
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		if ($method == 'do_payment')
		{
			$result= $api->exec('pm_tinkoff.set_invoice',
				array(
					'personal_account_num' => $_POST['personal_account_num'],
					'sum' => $_POST['sum'],
					'email' => $_POST['email'],
					'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api) ));
			// перенаправляем пользователя на страницу оплаты выставленного счета
			header('Location: '.$result['payment_url']);
			return;
		}
		else {
			// получаем флаг необходимости отправки фискальных данных
			$result= $api->exec('pm_tinkoff.get_fiscal_flag', array('payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)));
			$send_fiscal_data= $result['send_fiscal_data'];
			$api->smarty->assign('send_fiscal_data', $send_fiscal_data);
			// получаем емайл абонентов
			if ($send_fiscal_data) {
				$customer_contact= $api->exec('bl_billing.customer_contact.get', array('customer_id' => $api->session->customer_id))['customer_contact'];
				foreach ($customer_contact as $cc)
				{
					if ($cc['customer_contact_type'] == 21) // 21 - email
					{
						$api->smarty->assign('email', $cc['num']);
						break;
					}
				}
			}
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('pm_tinkoff/pm_tinkoff.tpl'));
	}

}}

?>
