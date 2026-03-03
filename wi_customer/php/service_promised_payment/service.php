<?php


namespace service_promised_payment{
class service
{
	const MODULE_NAME= 'service_promised_payment';
	//

	static function API_attach($api)
	{
		// проверяем: подлючен ли уже обещанный платеж
		$account_service=
			$api->exec('bl_billing.account_service.get', array(
			'account_id' => $api->session->account['id'],
			'module_name' => self::MODULE_NAME,
			'result' => 'account_service'
			))['account_service'][0];
		if (empty($account_service))
		{// услуга еще не подключена
			// текущий тарифный план
			$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
			// ищем услугу "Обещанный платеж" в тарифном плане
			$service= $api->exec('bl_billing.tariff_service.get', array(
				'tariff_id' => $tariff_id,
				'module_name' => self::MODULE_NAME,
				'result' => 'id'
				))['service'][0];
			//
			if ($service)
			{// вызываем обработчик подключения услуги
				$_POST['service_id']= $service['id'];
				//
				return array('action_id' => '.account.service.attach');
			}
			else
			{
				// услуга "Обещанный платеж" отсутствует в тарифном плане
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_missing.tpl'));
			}
		}
		else
		{// услуга уже подключена, отображаем информацию о подключенной услуге
			$_POST['service_id']= $account_service['service_id'];
			$_POST['account_service_id']= $account_service['id'];
			//
			return array('action_id' => '.account.service.info');
		}
	}

	//
	static function attach($api)
	{
		$account_id= $api->session->account['id'];
		$service_id= $_POST['service_id'];
		$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
		$method= $_POST['method'];
		//
		switch($method)
		{
			case 'attach':
			{
				$api->exec('bl_billing.account_service.attach',
					array('account_id' => $account_id, 'service_id' => $service_id,	'tariff_id' => $tariff_id,
						'options' => array (
							'remove_financial_block' => 1, // снять финансовую блокировку
							'ignore_money_shortage' => 1, // игнорировать недостаток ДС
							'promised_payment_sum' => $_POST['promised_payment_sum']
						)
					));
				$api->smarty->assign('service_attach', '1');
				// меняем имя переменной, тк 'service' используется
				$api->smarty->assign('attached_service', $api->smarty->getTemplateVars('service'));
				$api->smarty->clearAssign('service');
				//
				$api->session->reload(); // перезагружаем данные сессии
				//
				return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
			}
			default:
			{
				// рассчитываем доступную сумму обещанного платежа
				$api->smarty->assign($api->exec('service_promised_payment.promised_payment.get',
					array('id' => '0', 'account_id' => $account_id, 'service_id' => $service_id, 'tariff_id' => $tariff_id)));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'billing_period_unit'))));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_attach.tpl'));
			}
		}
	}

	//
	static function info($api)
	{
		$account_service_id= $_POST['account_service_id'];
		$service_id= $_POST['service_id'];
		$method= $_POST['method'];
		//
		switch($method)
		{
			default:
			{
				if (!empty($account_service_id))
				{// услуга уже подключена
					$account_id= $api->session->account['id'];
					$api->smarty->assign($api->exec('bl_billing.account_service.get', array('id' => $account_service_id, 'account_id' => $account_id)));
					// получаем список активных обещанных платежей для учетной записи
					$promised_payment= $api->exec('service_promised_payment.promised_payment.get', array(
						'account_id' => $api->session->account['id'],
						'status' => '1'
						))['promised_payment'];
					$promised_payment_sum= 0;
					foreach ($promised_payment as $pp)
					{
						if ($pp['payment'] && $pp['payment']['sum'])
							$promised_payment_sum+= $pp['payment']['sum'];
					}
					//
					$api->smarty->assign($api->exec('service_promised_payment.service_params.get', array('service_id' => $service_id)));
					//
					$api->smarty->assign('promised_payment', $promised_payment);
					$api->smarty->assign('promised_payment_sum', $promised_payment_sum);
				}
				else
				{// услуга еще не подключена
				}
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}

	}

}}

?>
