<?php

namespace notifier\message{
class message_send_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE');
		//
		$customer_id= $_POST['customer_id'];
		//
		$api->smarty->assign('admin_settings',$api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'customer_message_send'))['admin_settings']['customer_message_send']);
		//
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => array('notify_delivery', 'message_type'))));
		$api->smarty->assign($api->exec('notifier.gateway.get'));
		if ($customer_id)
			$api->smarty->assign($api->exec('bl_billing.customer_contact.get', array('customer_id' => $customer_id)));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('notifier/message/message_send_form.tpl'));
	}

	static function API_send($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE');
		//
		$customer_id= $_POST['customer_id'];
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if ($_POST['admin_settings']) {// сохраняем настройки
			$api->exec('bl_admin.settings.set',
				array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'customer_message_send', 'data' => $_POST['admin_settings']));
		}
		// отправляем уведомление
		//
		$params= $_POST['message_send'];
		$params['module_name']= 'notifier';
		//
		return array('data' => $api->exec('notifier.message.send', $params));
	}


	static function API_message_from_template($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE');
		//
		$message= '';
		$caption= '';
		$message_send= $_POST['message_send'];
		$customer_id= $message_send['customer_id'];
		$message_type= $message_send['message_type'];
		//
		if ($message_type != '') {
			// получаем список загруженных модулей
			//
			$module= $api->exec('module.get')['module'];
			$api->smarty->assign('module', $module);
			// получаем шаблон уведомления
			//
			$message_type= $api->exec('notifier.settings.get', array('name' => 'message_type', 'id' => $message_type))['message_type'];
			$message= $message_type['message'];
			if ($message_type['caption']) $caption= $message_type['caption'];
			//
			{
				$account= [];
				$personal_account= [];
				$customer= $api->exec('bl_billing.customer.get', array('id' => $customer_id))['customer'];
				$accounts= $api->exec('bl_billing.account.get', array('customer_id' => $customer_id))['account'];
				//
				foreach ($accounts as $b) {
					$account= $b;
					$personal_account= $account['personal_account'];
					break;
				}
				$api->smarty->assign('accounts', $accounts);
				$api->smarty->assign('account', $account);
				$api->smarty->assign('personal_account', $personal_account);
				$api->smarty->assign('customer', $customer);
			}
			//
			if ($module['bl_customer_portal']) {
				$customer_portal= [];
				$customer_portals= $api->exec('bl_customer_portal.account.get', array('customer_id' => $customer_id))['customer_portal_account'];
				foreach ($customer_portals as $cp) {
					if ($cp['active'] == 1) {
						$customer_portal= $cp;
						break;
					}
				}
				$api->smarty->assign('customer_portals', $customer_portals);
				$api->smarty->assign('customer_portal', $customer_portal);
				$api->smarty->assign('login', $customer_portal['login']);
				$api->smarty->assign('password', $customer_portal['password']);
			}
			//
			$message= $api->smarty->fetch('string:'.$message);
			$caption= $api->smarty->fetch('string:'.$caption);
			//
		}
		//
		return array('data' => [
			'message' => $message,
			'caption' => $caption,
			'errno' => '0'
		]);
	}

}}

?>
