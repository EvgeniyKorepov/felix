<?php


namespace bl_customer_portal{
class payment
{
	static function API_select($api)
	{
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		// получаем метод оплаты и платежные сервисы "по умолчанию"
		$profile_data= $api->exec('bl_customer_portal.settings.get', array('name' => $profile_type, 'id' => $api->session->profile_id))[$profile_type];
		//
		$menu= $api->session->get_menu();
		if (!empty($menu['group']))
		{
			$pd= $profile_data[$menu['id']];
			$default_payment_method_id= $pd['default_payment_method_id'];
			$default_payment_service_id= $pd['default_payment_service_id'];
			//
			if ($default_payment_method_id) $action_id= $menu['id'].'.'.$default_payment_method_id;
			else if ($default_payment_service_id) $action_id= $menu['id'].'.'.$default_payment_service_id;
			else $action_id= $menu['group'][0]['id'];
			//
			return array('action_id' => $action_id);
		}
		return array('html' => $api->smarty->fetch('bl_customer_portal/payment.tpl'));
	}

	static function API_other_account($api)
	{
		$api->smarty->assign('other_personal_account', '1');
		$api->smarty->assign('personal_account_num', '');
		return array('action_id' => '.personal_account.new_payment');
	}

	static function API_history($api)
	{
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		// получаем параметры отображения истории платежей
		// -- payment_history_show_receipt
		$menu_id= '.personal_account.payment_history';
		$menu_settings= $api->exec('bl_customer_portal.settings.get',
			array(
				'name' => $profile_type,
				'id' => $api->session->profile_id,
				'param' => $menu_id)
			)[$profile_type][$menu_id];
		$api->smarty->assign('menu_settings', $menu_settings);
		if ($menu_settings['payment_history_show_receipt'] == '1') {
			$personal_account_id= $api->session->personal_account['id'];
			if ($personal_account_id) {
				$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('id' => $personal_account_id)));
				$api->smarty->assign($api->exec('bl_billing.receipt.get', array('personal_account_id' => $personal_account_id, 'get_data' => '1')));
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'receipt_status', 'receipt_type'))));
			}
		}
		//
		$profile_data= $api->exec('bl_customer_portal.settings.get', array('name' => $profile_type, 'id' => $api->session->profile_id))[$profile_type];
		//
		$personal_account_id= $api->session->personal_account['id'];
		if ($personal_account_id) {
			$payment= $api->exec('bl_billing.payment.get', array('personal_account_id' => $personal_account_id, 'sort' => 'payment.id', 'sort_desc' => '1'))['payment'];
			$pr= array();
			if ($menu_settings['payment_history_receipt_link'] == '1') {
				$receipt= $api->exec('bl_billing.receipt.get', array('personal_account_id' => $personal_account_id, 'get_data' => '1'))['receipt'];
				foreach ($receipt as $r) {
					$payment_id= $r['payment_id'];
					if ($pr[$payment_id]) $pr[$payment_id].array_push($r);
					else $pr[$payment_id]= array($r);
				}
				foreach ($payment as &$p) {
					$payment_id= $p['id'];
					if ($pr[$payment_id]) $p['receipt']= $pr[$payment_id];
				}
			}
			//
			$api->smarty->assign('payment', $payment);
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'account_type')));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/payment_history.tpl'));
	}

	static function get_payment_service_id($api, $action_id= '')
	{
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		//
		if ($action_id == '') $action_id= $api->session->action_id;
		$id= $api->exec('bl_customer_portal.settings.get', array('name' => $profile_type,
			'id' => $api->session->profile_id,
			'param' => $action_id))[$profile_type][$action_id]['id'];
		//
		if ($id) {
			$count= count($id);
			//
			if ($count > 1)	return $id[rand(0, $count-1)];
			else if ($count == 1) return $id[0];
		}
		//
		return 0;
	}

}}

?>
