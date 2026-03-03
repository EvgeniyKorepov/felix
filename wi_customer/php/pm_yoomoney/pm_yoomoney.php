<?php


namespace pm_yoomoney{
class pm_yoomoney
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		if ($method == 'do_payment')
		{
			$api->smarty->assign($api->exec('pm_yoomoney.get_form',
				array('personal_account_num' => $_POST['personal_account_num'], 'sum' => $_POST['sum'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)))
			);
		}
		else
		{
			$api->smarty->assign($api->exec('pm_yoomoney.get_form',
				array('fee_data' => '1', 'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api))
			));
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('pm_yoomoney/pm_yoomoney.tpl'));
	}

}}

?>
