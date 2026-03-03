<?php

namespace bl_billing\pricelist{
class pricelist_tariff_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.tariff_group.get', array('tree' => '1', 'result' => 'tariff_group')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/pricelist/pricelist_tariff_catalog_form.tpl'));
	}
}}

?>