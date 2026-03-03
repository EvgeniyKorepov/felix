<?php


namespace service_iptvportal{
class service
{
	const MODULE_NAME= 'service_iptvportal';
	//
	static function get_package($api, $service_id)
	{
		$service_params= $api->exec('service_iptvportal.service_params.get', array('service_id' => $service_id))['service_params'];
		$package_id= $service_params['package_id'];
		if ($package_id)
		{
			// список каналов в пакете
			$iptvportal_config_id= $service_params['iptvportal_config_id'];
			$result= $api->exec('service_iptvportal.package.get',
				array('id' => $package_id, 'iptvportal_config_id' => $iptvportal_config_id, 'data' => '1'));
			if ($result['media_img_url'])
			{
				$media_img_url= $result['media_img_url'];
				foreach ($result['package'] as &$p)
				{
					foreach ($p['data'] as &$d)
					{
						$api->smarty->assign($d);
						$d['media_img_url']= $api->smarty->fetch('string:'.$media_img_url);
					}
				}
			}
			$api->smarty->assign('package', $result['package']);
		}
	}

	//
	static function attach($api)
	{
		$service_id= $_POST['service_id'];
		$method= $_POST['method'];
		//
		switch($method)
		{
			default:
			{
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				self::get_package($api, $service_id);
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
					$api->smarty->assign($api->exec('service_iptvportal.account_params.get', array('account_id' => $account_id)));
				}
				else
				{// услуга еще не подключена
				}
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				self::get_package($api, $service_id);
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
