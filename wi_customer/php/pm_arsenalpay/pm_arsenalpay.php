<?php


namespace pm_arsenalpay{
class pm_arsenalpay
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		$api->smarty->assign($api->exec('pm_arsenalpay.get_form', array('payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api))));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('pm_arsenalpay/pm_arsenalpay.tpl'));
	}

}}

?>
