<?php


namespace service_access_code{
class service
{
	const MODULE_NAME= 'service_access_code';
	//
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
					$api->smarty->assign($api->exec('service_access_code.account_service.info', array('account_service_id' => $account_service_id)));
				}
				else
				{// услуга еще не подключена
				}
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
