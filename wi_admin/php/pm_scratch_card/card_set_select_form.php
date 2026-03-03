<?php

namespace pm_scratch_card{
class card_set_select_form
{
	static function API_get($api)
	{
		$api->require_priv('PM_SCRATCH_CARD.CARD_SET.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('pm_scratch_card.scratch_card_set.get', array('get_stat' => '1')));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('pm_scratch_card/card_set_select_form.tpl'));
	}

}}

?>
