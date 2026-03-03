<?php


namespace pm_rbs{
class pm_rbs
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		$order_id= $_POST['order_id'];
		//
		$order_id_get= $_GET['orderId'];
		//
		if (isset($order_id_get) && !$api->mobile_app)
		{
			$api->smarty->assign(array('order_id_get' => $order_id_get));
			//
			setcookie('customer_portal_action_id', '', time()-3600, '/'); // удаляем куку
			//
			return array('html' => $api->smarty->fetch('pm_rbs/pm_rbs_redirect.tpl'));
		}
		elseif ((isset($order_id) && !$api->mobile_app) || ($api->mobile_app && isset($order_id_get)))
		{
			if ($api->mobile_app) {
				$order_id= $order_id_get;
				$api->smarty->assign('order_id', $order_id);
				setcookie('customer_portal_action_id', '', time()-3600, '/'); // удаляем куку
			}
			$api->exec('pm_rbs.update', array('order_id' => $order_id));
			$api->smarty->assign($api->exec('pm_rbs.get_status', array('order_id' => $order_id)));
			$status= $personal_account_id= $api->smarty->getTemplateVars('pm_rbs_invoice')['status'];
			if ($status == 0 || $status == 1 || $status == 2 || $status == 5)
			{
				$personal_account_id= $api->smarty->getTemplateVars('pm_rbs_invoice')['personal_account_id'];
				$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('id' => $personal_account_id)));
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				return array('html' => $api->smarty->fetch('pm_rbs/pm_rbs_success.tpl'));
			}
			else
			{
				return array('html' => $api->smarty->fetch('pm_rbs/pm_rbs_fail.tpl'));
			}
			//
			//
		}
		elseif ($method == 'do_payment')
		{
			$result= $api->exec('pm_rbs.set_invoice',
				array(
					'personal_account_num' => $_POST['personal_account_num'],
					'description' => $_POST['personal_account_num'],
					'sum' => $_POST['sum'],
					'email' => $_POST['email'],
					'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api) ));
			// устанавливаем 'action_id' в куки для редиректа при возврате пользователя (?orderId=77648656-e3c8-4f7d-8169-952df7d72c9a)
			setcookie('customer_portal_action_id', $api->session->action_id, 0, '/');
			setcookie('customer_portal_session_uid', $api->session->uid, 0, '/');
			// перенаправляем пользователя на страницу оплаты выставленного счета
			header('Location: '.$result['form_url']);
			return;
		}
		else
		{
			// получаем флаг необходимости отправки фискальных данных
			$result= $api->exec('pm_rbs.get_fiscal_flag', array('payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)));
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
		return array('html' => $api->smarty->fetch('pm_rbs/pm_rbs.tpl'));
	}


}}

?>
