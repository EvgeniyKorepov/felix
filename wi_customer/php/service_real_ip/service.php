<?php


namespace service_real_ip{
class service
{
	const MODULE_NAME= 'service_real_ip';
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
			{// дополнительно передаем id набора параметров подключения учетной записи к услуге "Интернет"
				$account_id= $api->session->account['id'];
				$account_service_id= $api->exec('bl_billing.account_service.attach',
					array('account_id' => $account_id, 'service_id' => $service_id,	'tariff_id' => $tariff_id,
						'options' => array('account_params_id' => $_POST['account_params_id'])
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
				// получаем список подключенных внешних ip адресов
				$api->smarty->assign($api->exec('service_real_ip.usage.get',
					array(
						'account_id' => $account_id
					)));
				// получаем список локальных ip адресов
				$api->smarty->assign($api->exec('service_inet.account_params.get',
					array(
						'account_id' => $account_id
					)));
				//
				return;
			}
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
					// получаем параметры подключения к услуге (локальный ip -> внешний ip)
					$api->smarty->assign($api->exec('service_real_ip.usage.get',
						array(
							'account_id' => $account_id,
							'account_service_id' => $account_service_id
						)));
					$usage= $api->smarty->getTemplateVars('usage')[0];
					if ($usage && $usage['account_params_id'])
					{
						$api->smarty->assign($api->exec('service_inet.account_params.get', array('id' => $usage['account_params_id'])));
					}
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
