<?php


namespace service_smotreshka{
class service
{
	const MODULE_NAME= 'service_smotreshka';
	const IMAGES_PATH= '/templates/service_smotreshka/css/images/';
	//
	static function sort_by_name($item1,$item2) {
		if ($item1['name'] == $item2['name']) return 0;
		return ($item1['name'] > $item2['name']) ? 1 : -1;
	}

	//
	static function attach($api)
	{
		$service_id= $_POST['service_id'];
		$method= $_POST['method'];
		$account_id= $api->session->account['id'];
		//
		switch($method)
		{
			case 'attach':
			{
				return;
			}
			case 'cancel':
			{
				return;
			}
			default:
			{
				//
				$service_params= $api->exec('service_smotreshka.service_params.get', array('service_id' => $service_id))['service_params'];
				$api->smarty->assign('service_params', $service_params);
				$channels_id= $service_params['channels_id'];
				if ($channels_id)
				{
					// получаем список ТВ пакетов
					$channels= $api->exec('service_smotreshka.channels.get', array('id' => $channels_id, 'data' => '1'))['channels'];
					// корректируем пути к изображениям (иконкам) ТВ каналов
					foreach ($channels as &$c) {
						foreach ($c['data'] as &$p) {
							$p['image']= self::IMAGES_PATH.basename($p['image']);
						}
						usort($c['data'], array('\service_smotreshka\service','sort_by_name'));
					}
					//
					$api->smarty->assign('channels', $channels);
				}
				//
				// список подключенных пакетов
				$api->smarty->assign($api->exec('service_smotreshka.account_packet.get', array('account_id' => $account_id)));
				//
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
		$account_id= $api->session->account['id'];
		//
		switch($method)
		{
			default:
			{
				//
				if (!empty($account_service_id))
				{// услуга уже подключена
					$account_id= $api->session->account['id'];
					$api->smarty->assign($api->exec('bl_billing.account_service.get', array('id' => $account_service_id, 'account_id' => $account_id)));
					$api->smarty->assign($api->exec('service_smotreshka.account_params.get', array('account_id' => $account_id)));
				}
				else
				{// услуга еще не подключена
				}
				//
				$service_params= $api->exec('service_smotreshka.service_params.get', array('service_id' => $service_id))['service_params'];
				$api->smarty->assign('service_params', $service_params);
				$channels_id= $service_params['channels_id'];
				if ($channels_id)
				{
					// получаем список ТВ пакетов
					$channels= $api->exec('service_smotreshka.channels.get', array('id' => $channels_id, 'data' => '1'))['channels'];
					// корректируем пути к изображениям (иконкам) ТВ каналов
					foreach ($channels as &$c) {
						foreach ($c['data'] as &$p) {
							$p['image']= self::IMAGES_PATH.basename($p['image']);
						}
						usort($c['data'], array('\service_smotreshka\service','sort_by_name'));
					}
					//
					$api->smarty->assign('channels', $channels);
				}
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				// список подключенных пакетов
				$api->smarty->assign($api->exec('service_smotreshka.account_packet.get', array('account_id' => $account_id)));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
