<?php


namespace pm_payonline{
class pm_payonline
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		if ($method == 'do_payment')
		{
			$api->smarty->assign($api->exec('pm_payonline.get_form',
				array('personal_account_num' => $_POST['personal_account_num'], 'sum' => $_POST['sum'], 'currency' => $api->session->personal_account['currency'],
					'payment_service_id' => \bl_customer_portal\payment::get_payment_service_id($api)))
			);
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('pm_payonline/pm_payonline.tpl'));
	}

}}

?>
