<?php

namespace bl_customer_portal{

class service
{
	static function API_select($api)
	{
		if ($api->session->account['id'])
		{
			$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
			$api->smarty->assign($api->exec('bl_billing.account_service.get', array('account_id' => $api->session->account['id'])));
			$api->smarty->assign($api->exec('bl_billing.account_discount.get', array('account_id' => $api->session->account['id'])));
			$api->smarty->assign($api->exec('bl_billing.tariff_service.get', array('tariff_id' => $tariff_id)));
			$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $tariff_id)));
			$api->smarty->assign($api->exec('bl_billing.service_group.get', array('result' => 'service_group', 'tariff_service_group' => '1')));
			//
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		}
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/service_select.tpl'));
	}

	static function API_attach($api)
	{
		$service_id= $_POST['service_id'];
		$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
		$method= $_POST['method'];
		$module_name= 'bl_customer_portal';

		// выполняем проверку на переопределение обработчика подключения услуги
		$service= array();
		if ($service_id && $method != 'cancel')
		{
			$service= $api->exec('bl_billing.service.get', array('id' => $service_id));
			// если переопределен обработчик подключения услуги, вызываем его ... возможно для ускорения добавить параметр в класс услуги
			// или сделать обязательным наличие файла 'service.php'
			$module_name= $service['service']['service_class']['module_name'];
			if ($module_name)
			{
				if (@include_once($module_name.'/service.php'))
				{
					$classname= $module_name."\\service";
					$funcname= 'attach';
					if (method_exists($classname, $funcname))
					{
						$api->smarty->assign($service);
						$result= $classname::$funcname($api);
						if ($result) return $result; // если обработчик ничего не вернул, продолжаем
					}
				}
			}
		}

		// выполняем стандартный обработчик подключения услуги
		switch($method)
		{
			case 'attach':
			{
				$account_id= $api->session->account['id'];
				$account_service_id= $api->exec('bl_billing.account_service.attach',
					array('account_id' => $account_id, 'service_id' => $service_id,	'tariff_id' => $tariff_id
					))['account_service']['id'];
				$_POST['account_service_id']= $account_service_id;
				//
				$api->smarty->assign('service_attach', '1');
				//
				$api->smarty->assign('attached_service', $service['service']);
				//
				$api->session->reload(); // перезагружаем данные сессии
				//
				//return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
				return array('action_id' => '.account.service.info'); //
			}
			case 'cancel':
			{
				return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
			}
			default:
			{
				$api->smarty->assign($service);
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch($module_name.'/service_attach.tpl'));
			}
		}
	}

	static function API_detach($api)
	{
		$account_service_id= $_POST['account_service_id'];
		$service_id= $_POST['service_id'];
		$method= $_POST['method'];
		$module_name= 'bl_customer_portal';

		// выполняем проверку на переопределение обработчика подключения услуги
		$service= array();
		if ($service_id && $method != 'cancel')
		{
			$service= $api->exec('bl_billing.service.get', array('id' => $service_id));
			// если переопределен обработчик подключения услуги, вызываем его ... возможно для ускорения добавить параметр в класс услуги
			// или сделать обязательным наличие файла 'service.php'
			$module_name= $service['service']['service_class']['module_name'];
			if ($module_name)
			{
				if (@include_once($module_name.'/service.php'))
				{
					$classname= $module_name."\\service";
					$funcname= 'detach';
					if (method_exists($classname, $funcname))
					{
						$api->smarty->assign($service);
						$result= $classname::$funcname($api);
						if ($result) return $result; // если обработчик ничего не вернул, продолжаем
					}
				}
			}
		}

		// выполняем стандартный обработчик подключения услуги
		switch($method)
		{
			case 'detach':
			{
				$account_id= $api->session->account['id'];
				$api->exec('bl_billing.account_service.detach',
					array('account_id' => $account_id, 'account_service_id' => $account_service_id));
				$api->smarty->assign('service_detach', '1');
				//
				$api->smarty->assign('detached_service', $api->exec('bl_billing.service.get', array('id' => $service_id))['service']);
				//
				$api->session->reload(); // перезагружаем данные сессии
				//
				return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
			}
			case 'cancel':
			{
				return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
			}
			default:
			{
				// получаем параметры услуги
				$api->smarty->assign($api->exec('bl_billing.service.get', array('id' => $service_id)));
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch($module_name.'/service_detach.tpl'));
			}
		}
	}


	static function API_info($api)
	{
		$account_service_id= $_POST['account_service_id'];
		$service_id= $_POST['service_id'];
		$method= $_POST['method'];
		$module_name= 'bl_customer_portal';
		//
		// выполняем проверку на переопределение обработчика вывода информации об услуге
		$service= array();
		if ($service_id && $method != 'back')
		{
			$service= $api->exec('bl_billing.service.get', array('id' => $service_id));
			//$api->smarty->assign($service);
			//
			$module_name= $service['service']['service_class']['module_name'];
			if ($module_name)
			{
				if (include_once($module_name.'/service.php'))
				{
					$classname= $module_name."\\service";
					$funcname= 'info';
					if (method_exists($classname, $funcname))
					{
						$api->smarty->assign($service);
						$result= $classname::$funcname($api);
						if ($result) return $result; // если обработчик ничего не вернул, продолжаем
					}
				}
			}
		}

		// выполняем стандартный обработчик вывода информации об услуге
		switch($method)
		{
			case 'back':
			{
				return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
			}
			default:
			{
				if (!empty($account_service_id))
				{// услуга уже подключена
					$account_id= $api->session->account['id'];
					$api->smarty->assign($api->exec('bl_billing.account_service.get', array('id' => $account_service_id, 'account_id' => $account_id)));
				}
				else
				{// услуга еще не подключена
					$api->smarty->assign($service);
				}
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch($module_name.'/service_info.tpl'));
			}
		}
	}


	static function API_stat($api)
	{
		$service_class_id= $_POST['service_class_id'];
		//
		$account_id= $api->session->account['id'];
		if ($account_id)
		{
			// получаем список классов подключенных услуг
			$service_class= array();
			$service_class_method= array();
			//$api->smarty->assign('service_class', $service_class);
			$account_service= $api->exec('bl_billing.account_service.get', array('account_id' => $account_id))['account_service'];
			foreach ($account_service as $as)
			{
				$module_name= $as['service']['service_class']['module_name'];
				if ($module_name && !isset($service_class[$module_name]))
				{
					if (include_once($module_name.'/service.php'))
					{
						$classname= $module_name."\\service";
						$funcname= 'stat';
						if (method_exists($classname, $funcname))
						{
							$service_class[$module_name]= $as['service']['service_class'];
							if ($service_class_id == $as['service']['service_class']['id'] || !$service_class_id)
							{
								$service_class_method= array($classname, $funcname); // будем выводить статистику по данному классу услуг
								if (!$service_class_id) $service_class_id= $as['service']['service_class']['id'];
							}
						}
					}
				}
			}
			$api->smarty->assign('service_class', $service_class);
			$api->smarty->assign('service_class_id', $service_class_id);
			//
			// вызываем внешний обработчик отображения статистики для класса услуг (если определен)
			//
			if ($service_class_method) return $service_class_method($api);
		}
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/service_stat.tpl'));
	}

}}

?>
