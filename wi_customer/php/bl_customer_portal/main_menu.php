<?php


namespace bl_customer_portal{
class main_menu
{
	static function API_get($api)
	{
		if ($api->mobile_app) {
			$session= $api->session;
			$data= &$session->data;
			//
			@$customer_message_id= $_POST['del_customer_message_id'];
			if ($customer_message_id) {
				//
				$api->exec('notifier.message.del', array('id' => $customer_message_id, 'num' => $api->session->customer_id));
				$data['timestamp']= 0;
			}
			@$fcm_token= $_POST['fcm_token'];
			@$fcm_project_id= $_POST['fcm_project_id'];
			if ($fcm_token && $fcm_project_id) {
				//
				$token= 'fcm:'.$fcm_project_id.'|'.$fcm_token;
				//
				$cc= [
					'customer_contact_type' => 31, // мобильное приложение
					'customer_id' => $session->customer['id'],
					'token' => $token,
					'num' => $_POST['app_name'].' '.$_POST['version'].'-'.$_POST['build_number'],
					'notify' => '1',
					'comment' => date('d.m.Y H:i:s')
				];
				//
				$customer_contact= $api->exec('bl_billing.customer_contact.get',
					array('customer_id' => $session->customer->id, 'token' => $token))['customer_contact'];
				if (!empty($customer_contact) && $customer_contact[0]) {// обновляем существующую запись
					$cc['id']= $customer_contact[0]['id'];
				}
				else {// добавляем новую запись
					$cc['id']= '0';
				}
				$api->exec('bl_billing.customer_contact.set', $cc);
			}
	//		if ($_POST['reload'] == '1') $session->reload();
			if (time() - $data['timestamp'] > 0) $session->reload();
			//
			$data['multiacc']= $session->multiacc;
			$data['customer']= $session->customer;
			$data['customer_message']= $session->customer_message;
			$data['account']= $session->account;
			$data['personal_account']= $session->personal_account;
			$data['menu']= $session->menu;
			$data['profile_data']= $session->profile_data;
			//
			$data['settings']= $api->exec('bl_billing.settings.get', array(
				'name' => array('currency', 'account_type', 'account_block_type', 'billing_period_unit')));
			//
			$data['errno']= '0';
			//
	//		sleep(2);
			return array('data' => $data);
		}
		else {
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type', 'account_block_type'))));
			//
			$customer_message_id= $_POST['del_customer_message_id'];
			if ($customer_message_id)
			{
				$api->exec('notifier.message.del', array('id' => $customer_message_id, 'num' => $api->session->customer_id));
				$api->session->reload();
			}
			//
			return array('html' => $api->smarty->fetch('bl_customer_portal/main_menu.tpl'));
		}
	}

	static function API_exit($api)
	{
		$api->session->close();
		$_POST['action_id']= '';
		setcookie('customer_portal_session_uid', '', time() - 3600, '/');
		$api->handle();
	}

}}

?>
