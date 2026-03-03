<?php


namespace pm_qiwi_wallet{
class pm_qiwi_wallet
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		if ($method == 'do_payment')
		{
			$result= $api->exec('pm_qiwi_wallet.set_invoice',
				array(
					'phone_number' => $_POST['phone_number'],
					'personal_account_num' => $_POST['personal_account_num'],
					'sum' => $_POST['sum'],
					'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)));
			// перенаправляем пользователя на страницу оплаты выставленного счета
			header('Location: '.$result['redirect_url']);
			return;
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('pm_qiwi_wallet/pm_qiwi_wallet.tpl'));
	}

}}

?>
