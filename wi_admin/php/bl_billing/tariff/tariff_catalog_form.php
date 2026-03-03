<?php

namespace bl_billing\tariff{
class tariff_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.tariff_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff/tariff_catalog_form.tpl'));
	}


}}

?>
