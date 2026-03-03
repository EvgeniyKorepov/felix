<?php


namespace pm_qiwi_kassa{
class pm_qiwi_kassa
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		if ($method == 'do_payment')
		{
			$phone= preg_replace("/[^0-9]/", '', $_POST['phone']); // оставляем только цифры
			$result= $api->exec('pm_qiwi_kassa.set_invoice',
				array(
					'personal_account_num' => $_POST['personal_account_num'],
					'sum' => $_POST['sum'],
					'phone' => $phone,
					'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)));
			// перенаправляем пользователя на страницу оплаты выставленного счета
			header('Location: '.$result['redirect_url']);
			return;
		}
		// получаем номера мобильных телефонов абонентов
		$customer_contact= $api->exec('bl_billing.customer_contact.get', array('customer_id' => $api->session->customer_id))['customer_contact'];
		foreach ($customer_contact as $cc)
		{
			if ($cc['customer_contact_type'] == 11) // 11 - Мобильный телефон
			{
				$api->smarty->assign('phone', $cc['num']);
				break;
			}
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'customer_contact_type'))));
		//
		return array('html' => $api->smarty->fetch('pm_qiwi_kassa/pm_qiwi_kassa.tpl'));
	}

}}

?>
