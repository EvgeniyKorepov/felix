<?php


namespace service_autopay{
class bankcards
{
	const MODULE_NAME= 'service_autopay';
	//
	static function API_info($api)
	{
		if ($_POST['method'] == 'binding_del')
		{
			$detach_autopay= $_POST['detach_autopay'];
			$api->smarty->assign('bankcard', $_POST['bankcard']);
			//
			if (!$detach_autopay)
			{// проверяем наличие автоплатежей для данной карты
				$binding_id= $_POST['binding_id'];
				$autopay= $api->exec('service_autopay.autopay.get', array(
					'personal_account_id' => $api->session->account['personal_account_id'],
					'binding_id' => $binding_id
				))['autopay'];
				//
				if ($autopay)
				{
					$api->smarty->assign('binding_id', $binding_id);
					$api->smarty->assign('autopay', $autopay);
					return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/bankcards_del.tpl'));
				}
			}
			//
			//
			$params= array();
			$params['binding_id']= $_POST['binding_id'];

			// получаем настройки автоплатежей для профиля ЛК
			$autopay_method= \service_autopay\autopay::get_autopay_method($api);
			$params['payment_module_id']= $autopay_method['payment_module_id'];
			$params['payment_service_id']= \bl_customer_portal\payment::get_payment_service_id($api, $autopay_method['autopay_action_id']);
			$params['personal_account_id']= $api->session->account['personal_account_id'];
			$params['detach_autopay']= $detach_autopay;
			//
			$api->exec('service_autopay.bankcard.del', $params);
			//
			{// получаем связки с банковскими картами
				$bindings= \service_autopay\autopay::get_bindings($api);
				// сохраняем данные в кэше
				$api->exec('bl_customer_portal.session.set', array('session_uid' => $api->session->uid, 'id' => 'autopay_bindings', 'data' => $bindings));
				$api->smarty->assign('bindings', $bindings);
			}
			//
			$api->smarty->assign('binding_del', '1');
		}
		else if ($_POST['method'] == 'binding_add')
		{
			// получаем настройки автоплатежей для профиля ЛК
			$autopay_method= \service_autopay\autopay::get_autopay_method($api);
			//
			$result= $api->exec($autopay_method['module'].'.set_invoice',
				array(
					'personal_account_num' => $api->session->personal_account['num'],
					'description' => $_POST['description'],
					'sum' => $_POST['sum'],
					'refund' => '1',
					'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api, $autopay_method['autopay_action_id']),
					'mobile_app' => $api->mobile_app ));
			// устанавливаем 'action_id' в куки для редиректа при возврате пользователя (?orderId=77648656-e3c8-4f7d-8169-952df7d72c9a)
			setcookie('customer_portal_action_id', $api->session->action_id, 0, '/');
			setcookie('customer_portal_session_uid', $api->session->uid, 0, '/');
			setcookie('service_autopay_card_binding', '1', time() + 120, '/');
			// перенаправляем пользователя на страницу оплаты выставленного счета
			header('Location: '.$result['form_url']);
			return;
		}
//		else if ($_POST['method'] == 'binding_refresh')
		{
			@$card_binding= $_COOKIE['service_autopay_card_binding'];
			$bindings= \service_autopay\autopay::get_bindings($api);
			$api->smarty->assign('bindings', $bindings);
			if (!$bindings && ($_POST['method'] == 'binding_refresh' || $card_binding == '1')) {
				$api->smarty->assign('binding_in_progress', '1');
			}
			else {
				$api->smarty->assign('binding_in_progress', '0');
			}
		}
		//
		//
		//
		//
		//
//		$result= @$api->exec('bl_customer_portal.session.get', array('session_uid' => $api->session->uid, 'id' => 'autopay_bindings'));
//		if ($result['errno'] === '0')
//		{// данные найдены в кэше
//			$api->smarty->assign('bindings', $result['autopay_bindings']);
//		}
//		else
		{// получаем связки с банковскими картами
			if ($card_binding == '1') {
				if (isset($_COOKIE['service_autopay_card_binding'])) unset ($_COOKIE['service_autopay_card_binding']);
				setcookie('service_autopay_card_binding', '', -1, '/'); // удаляем куку
			}
//			$api->smarty->assign('binding_in_progress', '1');
			// сохраняем данные в кэше
			//$api->exec('bl_customer_portal.session.set', array('session_uid' => $api->session->uid, 'id' => 'autopay_bindings', 'data' => $bindings));
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/bankcards.tpl'));
		//
	}

}}

?>
