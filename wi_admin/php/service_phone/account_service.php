<?php
//
//	информация о подключенной услуге "Телефон"
//
namespace service_phone{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$result= $api->exec('service_phone.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id));
		//
		$api->smarty->assign($result);
	}
}}
?>
