<?php

namespace bl_billing\tariff_transition{
class tariff_transition_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.tariff_transition.get', $_POST['tariff_transition']));
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('tree' => '1'))); // дерево тарифов
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff_transition/tariff_transition_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.SET');
		//
		return array('data' => $api->exec('bl_billing.tariff_transition.set', $_POST['tariff_transition']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.SET');
		//
		return array('data' => $api->exec('bl_billing.tariff_transition.del', $_POST['tariff_transition']));
	}
}}

?>
