<?php

namespace service_drweb{

class service
{
	const MODULE_NAME= 'service_drweb';
	//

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
					// получаем параметры подключения к услуге (ссылку на дистрибутив)
					$api->smarty->assign($api->exec('service_drweb.account_params.get',
						array('account_service_id' => $account_service_id, 'account_id' => $account_id, 'download_link' => '1')));
				}
				else
				{// услуга еще не подключена
				}
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				if ($method == 'attach') return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_attach_info.tpl'));
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}

	}

}}

?>