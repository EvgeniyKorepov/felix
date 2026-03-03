<?php
//
//	информация о подключенной услуге "SERVICE_NAME"
//
namespace service_smotreshka{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$api->smarty->assign($api->exec('service_smotreshka.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id)));
		$api->smarty->assign($api->exec('service_smotreshka.smotreshka_config.get'));
	}

	static function API_resync($api)
	{
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('service_smotreshka.update', array('account_id' => $account_id)));
		//
		return array('data', array('errno' => '0'));
	}

}}
?>
