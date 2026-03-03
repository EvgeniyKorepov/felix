<?php


namespace service_freeze{
class service
{
	const MODULE_NAME= 'service_freeze';
	//

	static function API_attach($api)
	{
		// проверяем: подлючена ли уже заморозка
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
			// ищем услугу "Заморозка" в тарифном плане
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
				// услуга "Заморозка" отсутствует в тарифном плане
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
							'freeze_date_start' => $_POST['freeze_date_start'],
							'freeze_date_finish' => $_POST['freeze_date_finish']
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
				// получаем параметры (ограничения) услуги "Заморозка"
				$api->smarty->assign($api->exec('service_freeze.service_params.get', array('service_id' => $service_id)));
				// получаем информацию о последней заморозке данной учетной записи
				$api->smarty->assign($api->exec('service_freeze.freeze.get', array('account_id' => $account_id, 'last_freeze' => '1')));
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
					// получаем параметры текущей заморозки для учетной записи
					$api->smarty->assign($api->exec('service_freeze.freeze.get', array('account_id' => $api->session->account['id'], 'last_freeze' => '1')));
				}
				else
				{// услуга еще не подключена
				}
				// получаем параметры (ограничения) услуги "Заморозка"
				$api->smarty->assign($api->exec('service_freeze.service_params.get', array('service_id' => $service_id)));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}

	}

}}

?>
