<?php

namespace pm_scratch_card{
class card_activate_form
{
	static function API_get($api)
	{
		$api->require_priv('PM_SCRATCH_CARD.ACTIVATE');
		//
		$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('customer_id' => $_POST['customer_id'])));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('pm_scratch_card/card_activate_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('PM_SCRATCH_CARD.ACTIVATE');
		//
		if ($_POST['card']['ignore_pin']) $api->require_priv('PM_SCRATCH_CARD.ACTIVATE_WITH_BROKEN_PIN');
		//
		return array('data' => $api->exec('pm_scratch_card.scratch_card.activate', $_POST['card']));
	}

}}

?>
