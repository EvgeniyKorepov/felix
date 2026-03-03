<?php


namespace service_microimpuls{
class service
{
	const MODULE_NAME= 'service_microimpuls';
	//
	static function attach($api)
	{
		$service_id= $_POST['service_id'];
		$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
		$method= $_POST['method'];
		//
		switch($method)
		{
			case 'attach': // переопределяем метод 'attach'
			{
				// получаем параметры подключения к сервису Microimpuls
				// 		если пользователь еще не зарегистрирован, регистрируем
				$account_id= $api->session->account['id'];
				$account_service_id= $api->exec('bl_billing.account_service.attach',
					array('account_id' => $account_id, 'service_id' => $service_id,	'tariff_id' => $tariff_id
					))['account_service']['id'];
				$_POST['account_service_id']= $account_service_id;
				//
				$api->smarty->assign('service_attach', '1');
				//
				$api->smarty->assign('attached_service', $api->smarty->getTemplateVars('service'));
				//
				$api->session->reload(); // перезагружаем данные сессии
				//
				//return array('action_id' => $api->session->trim_menu_id(-1)); // переход на уровень вверх
				return array('action_id' => '.account.service.info'); //
			}
			case 'cancel':
			{
				return;
			}
			default:
			{
				$account_id= $api->session->account['id'];
				$api->smarty->assign($api->exec('service_microimpuls.account_params.get', array('account_id' => $account_id)));
				//
				$tariff_id= $api->exec('service_microimpuls.service_params.get', array('service_id' => $service_id))['service_params']['tariff_id'];
				if ($tariff_id)
				{
					// список каналов в тарифе
					$api->smarty->assign(
						'microimpuls_tariff',
						$api->exec('service_microimpuls.tariff.get', array('id' => $tariff_id, 'get_channels' => '1'))['tariff']);
				}
				//
				return;
			}
			//
		}
		//
		return;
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
					$api->smarty->assign($api->exec('service_microimpuls.account_params.get', array('account_id' => $account_id)));
				}
				else
				{// услуга еще не подключена
				}
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				$tariff_id= $api->exec('service_microimpuls.service_params.get', array('service_id' => $service_id))['service_params']['tariff_id'];
				if ($tariff_id)
				{
					// список каналов в пакете
					$api->smarty->assign($api->exec('service_microimpuls.tariff.get', array('id' => $tariff_id, 'get_channels' => '1')));
				}
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
