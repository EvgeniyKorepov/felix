<?php


namespace service_moovi{
class service
{
	const MODULE_NAME= 'service_moovi';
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
				$moovi_tariff_id= $api->exec('service_moovi.service_params.get', array('service_id' => $service_id))['service_params']['moovi_tariff_id'];
				$tariff_services= $api->exec('service_moovi.tariff.get', array('id' => $moovi_tariff_id, 'get_services' => '1'))['tariff']['services'];
				usort($tariff_services, array('\service_moovi\service','sort_by_name'));
				$api->smarty->assign('tariff_services', $tariff_services);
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
		//
		switch($method)
		{
			default:
			{
				if (!empty($account_service_id))
				{// услуга уже подключена
					$account_id= $api->session->account['id'];
					$api->smarty->assign($api->exec('bl_billing.account_service.get', array('id' => $account_service_id, 'account_id' => $account_id)));
					$api->smarty->assign($api->exec('service_moovi.account_params.get', array('account_id' => $account_id)));
				}
				else
				{// услуга еще не подключена
				}
				//
				$moovi_tariff_id= $api->exec('service_moovi.service_params.get', array('service_id' => $service_id))['service_params']['moovi_tariff_id'];
				$tariff_services= $api->exec('service_moovi.tariff.get', array('id' => $moovi_tariff_id, 'get_services' => '1'))['tariff']['services'];
				usort($tariff_services, array('\service_moovi\service','sort_by_name'));
				$api->smarty->assign('tariff_services', $tariff_services);
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
