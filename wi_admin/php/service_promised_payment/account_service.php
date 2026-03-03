<?php
//
//	информация о подключенной услуге "Обещанный патёж"
//
namespace service_promised_payment{
class account_service
{
	static function API_get($api)
	{
		$account_service_id= $_POST['account_service_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		$result= $api->exec('service_promised_payment.account_service.info', array('account_service_id' => $account_service_id));
		//
		$api->smarty->assign($result);
	}
}}
?>
