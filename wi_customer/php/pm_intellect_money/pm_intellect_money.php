<?php


namespace pm_intellect_money{
class pm_intellect_money
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		@$order_id= $_COOKIE['customer_portal_order_id'];
		if (!isset($order_id)) @$order_id= $_POST['order_id'];
		//
		if ($method == 'do_payment')
		{
			$form= $api->exec('pm_intellect_money.get_form',
				array('personal_account_num' => $_POST['personal_account_num'], 'sum' => $_POST['sum'], 'email' => $_POST['email'],
					'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)))['form'];
			//
			$api->smarty->assign('form', $form);

			// устанавливаем 'action_id' в куки для редиректа при возврате пользователя
			setcookie('customer_portal_action_id', $api->session->action_id, 0, '/');
			setcookie('customer_portal_session_uid', $api->session->uid, 0, '/');
			setcookie('customer_portal_order_id', $form['order_id'], 0, '/'); // устанавливаем ID заказа на оплату
		}
		else {
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'customer_contact_type'))));
			//
			if (isset($order_id)) {
				setcookie('customer_portal_action_id', '', time()-3600, '/'); // удаляем куку
				setcookie('customer_portal_order_id', '', time()-3600, '/'); // удаляем куку
				//
				$api->smarty->assign('order_id', $order_id);
				$api->smarty->assign('personal_account', $api->session->personal_account);
				@$api->smarty->assign($api->exec('bl_customer_portal.memcache.get', array('id' => $order_id)));
				//
				return array('html' => $api->smarty->fetch('pm_intellect_money/pm_intellect_money_success.tpl'));
			}
			else {
				// получаем емайл абонентов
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
		return array('html' => $api->smarty->fetch('pm_intellect_money/pm_intellect_money.tpl'));
	}

}}

?>
