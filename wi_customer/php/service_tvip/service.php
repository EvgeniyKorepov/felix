<?php


namespace service_tvip{
class service
{
	const MODULE_NAME= 'service_tvip';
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
				$tvip_tariff_id= $api->exec('service_tvip.service_params.get', array('service_id' => $service_id))['service_params']['tvip_tariff_id'];
				$tariff_channels= $api->exec('service_tvip.tariff.get', array('id' => $tvip_tariff_id, 'get_channels' => '1'))['tariff']['channels'];
				usort($tariff_channels, array('\service_tvip\service','sort_by_name'));
				$api->smarty->assign('tariff_channels', $tariff_channels);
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
					$api->smarty->assign($api->exec('service_tvip.account_params.get', array('account_id' => $account_id)));
				}
				else
				{// услуга еще не подключена
				}
				//
				$tvip_tariff_id= $api->exec('service_tvip.service_params.get', array('service_id' => $service_id))['service_params']['tvip_tariff_id'];
				$tariff_channels= $api->exec('service_tvip.tariff.get', array('id' => $tvip_tariff_id, 'get_channels' => '1'))['tariff']['channels'];
				usort($tariff_channels, array('\service_tvip\service','sort_by_name'));
				$api->smarty->assign('tariff_channels', $tariff_channels);
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
