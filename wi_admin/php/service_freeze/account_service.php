<?php
//
//	информация о подключенной услуге "Заморозка"
//
namespace service_freeze{
class account_service
{
	static function API_get($api)
	{
		$account_service_id= $_POST['account_service_id'];
		//
		$result= $api->exec('service_freeze.account_service.info', array('account_service_id' => $account_service_id));
		//
		$api->smarty->assign($result);
	}
}}
?>
