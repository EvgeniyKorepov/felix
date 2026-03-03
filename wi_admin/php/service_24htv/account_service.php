<?php
//
//	информация о подключенной услуге "24часаТВ"
//
namespace service_24htv{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$result= $api->exec('service_24htv.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id));
		//
		$api->smarty->assign($result);
	}
}}
?>
