<?php


namespace pm_scratch_card{
class pm_scratch_card
{
	static function API_get($api)
	{
		$method= $_POST['method'];
		//
		if ($method == 'do_payment')
		{
			$api->smarty->assign($api->exec('pm_scratch_card.scratch_card.activate', array(
					'personal_account_num' => $_POST['personal_account_num'],
					'pin' => $_POST['card_pin'],
					'num' => $_POST['card_number']
					)));
			//
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
			//
			return array('html' => $api->smarty->fetch('pm_scratch_card/pm_scratch_card_success.tpl'));
		}
		//
		$api->smarty->assign('hide_payment_service_select', '1');
		return array('html' => $api->smarty->fetch('pm_scratch_card/pm_scratch_card.tpl'));
	}

}}

?>
