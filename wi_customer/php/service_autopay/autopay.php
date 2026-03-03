<?php


namespace service_autopay{
class autopay
{
	const MODULE_NAME= 'service_autopay';
	const ACTION_ID= '.personal_account.new_payment.credit_card.sberbank';
	//
	const PM_RBS= 1004;

	static function get_autopay_method($api)
	{// получаем настройки автоплатежей для профиля ЛК
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		//
		$menu_id= '.personal_account.autopay';
		$menu_settings= $api->exec('bl_customer_portal.settings.get',
			array(
				'name' => $profile_type,
				'id' => $api->session->profile_id,
				'param' => $menu_id)
			)[$profile_type][$menu_id];
		$autopay_method= $menu_settings['autopay_method'];
		if ($autopay_method == '') $autopay_method= 'credit_card.sberbank'; // метод автоплатежа "по умолчанию"
		//
		$autopay_method_data= $api->exec('service_autopay.settings.get', array('name' => 'autopay_method', 'id' => $autopay_method))['autopay_method'];
		if ($autopay_method_data) {
			$payment_module_id= $autopay_method_data['payment_module_id'];
		}
		if (!$payment_module_id) $payment_module_id= self::PM_RBS;
		$autopay_action_id= '.personal_account.new_payment.'.$autopay_method;
		//
		$module= $autopay_method_data['module'];
		if (!$module) $module= 'pm_rbs';
		//
		return array(
			'payment_module_id' => $payment_module_id,
			'autopay_action_id' => $autopay_action_id,
			'module' => $module
		);
	}


	static function get_bindings($api)
	{// получаем связки с банковскими картами
		$action_id= $api->session->action_id;
		//
		// получаем настройки автоплатежей для профиля ЛК
		$autopay_method= self::get_autopay_method($api);
		//
		$api->session->action_id= $autopay_action_id;
		$bindings= $api->exec('service_autopay.bankcard.get', array(
			'payment_module_id' => $autopay_method['payment_module_id'],
			'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api, $autopay_method['autopay_action_id']),
			'personal_account_id' => $api->session->account['personal_account_id']
		))['bindings'];
		$api->session->action_id= $action_id;
		//
		return $bindings;
	}

	static function API_info($api)
	{
		if ($_POST['method'] == 'autopay_attach')
		{
			$params= $_POST['autopay'];
			//
			// получаем настройки автоплатежей для профиля ЛК
			$autopay_method= self::get_autopay_method($api);
			//
			$params['payment_module_id']= $autopay_method['payment_module_id'];
			$params['payment_service_id']= \bl_customer_portal\payment::get_payment_service_id($api, $autopay_method['autopay_action_id']);
			$params['personal_account_id']= $api->session->account['personal_account_id'];
			//
			$api->exec('service_autopay.autopay.set', $params);
			//
			$api->smarty->assign('sum', $params['sum']);
			$api->smarty->assign('date_start', $params['date_start']);
			$api->smarty->assign('autopay_period', $params['period']);
			//
			$api->smarty->assign('autopay_attach', '1');
		}
		else if ($_POST['method'] == 'autopay_detach')
		{
			$params= array();
			$params['id']= $_POST['autopay_id'];
			$params['personal_account_id']= $api->session->account['personal_account_id'];
			//
			$api->exec('service_autopay.autopay.del', $params);
			//
			$api->smarty->assign('autopay_detach', '1');
		}
		else if ($_POST['method'] == 'autopay_new')
		{
			//$api->smarty->assign('bindings', $api->session->personal_account['bindings']);
//			$result= @$api->exec('bl_customer_portal.session.get', array('session_uid' => $api->session->uid, 'id' => 'autopay_bindings'));
//			if ($result['errno'] === '0')
//			{// данные найдены в кэше
//				$api->smarty->assign('bindings', $result['autopay_bindings']);
//			}
//			else {
				$api->smarty->assign('bindings', \service_autopay\autopay::get_bindings($api));
//			}
			//
			// получаем настройки автоплатежей для профиля ЛК
			$autopay_method= self::get_autopay_method($api);
			$api->smarty->assign($api->exec('service_autopay.settings.get', array('name' => array('period'))));
			//
			// получаем флаг необходимости отправки фискальных данных
			$result= $api->exec($autopay_method['module'].'.get_fiscal_flag', array('payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)));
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
			//
			return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/autopay_new.tpl'));
		}
		//
		//
		//
		{
//			$result= @$api->exec('bl_customer_portal.session.get', array('session_uid' => $api->session->uid, 'id' => 'autopay_bindings'));
//			if ($result['errno'] === '0')
//			{// данные найдены в кэше
//				$api->smarty->assign('bindings', $result['autopay_bindings']);
//			}
//			else
//			{// получаем связки с банковскими картами
				$bindings= self::get_bindings($api);
				// сохраняем данные в кэше
//				$api->exec('bl_customer_portal.session.set', array('session_uid' => $api->session->uid, 'id' => 'autopay_bindings', 'data' => $bindings));
				$api->smarty->assign('bindings', $bindings);
//			}
			//
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
			$api->smarty->assign($api->exec('service_autopay.settings.get', array('name' => array('period'))));
			$api->smarty->assign($api->exec('service_autopay.autopay.get', array('personal_account_id' => $api->session->account['personal_account_id'])));
			//
			return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/autopay.tpl'));
		}
	}

}}

?>
