<?php
//
//	управление услугой "Внешний IP-адрес"
//
namespace service_real_ip{
class account_service
{
	static function API_get($api)
	{
		$account_service_id= $_POST['account_service_id'];
		//
		$result= $api->exec('service_real_ip.account_service.info', array('account_service_id' => $account_service_id));
		//
		$api->smarty->assign($result);
	}

}}
?>
