<?php


namespace pm_cloudpayments{
class pm_cloudpayments
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		if ($method == 'do_payment')
		{
			$form= $api->exec('pm_cloudpayments.get_form',
				array('personal_account_num' => $_POST['personal_account_num'], 'sum' => $_POST['sum'], 'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)))['form'];
			//
			$phone= preg_replace("/[^0-9]/", '', $_POST['phone']); // оставляем только цифры
			$form['phone']= $phone;
			//
			$api->smarty->assign('form', $form);
		}
		else if ($method == 'show_status')
		{
			$status= $_POST['status'];
			if ($status == 'success')
			{
				return array('html' => $api->smarty->fetch('pm_cloudpayments/pm_cloudpayments_success.tpl'));
			}
		}
		else {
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
		}
		//
		return array('html' => $api->smarty->fetch('pm_cloudpayments/pm_cloudpayments.tpl'));
	}

}}

?>
