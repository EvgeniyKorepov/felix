<?php
//
//	информация о подключенной услуге "Wink"
//
namespace service_wink{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$result= $api->exec('service_wink.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id));
		array_push($result, $api->smarty->assign($api->exec('service_wink.wink_config.get')));
		//
		$api->smarty->assign($result);
	}
}}
?>
