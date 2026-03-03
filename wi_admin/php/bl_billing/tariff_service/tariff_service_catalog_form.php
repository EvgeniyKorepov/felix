<?php

namespace bl_billing\tariff_service{
class tariff_service_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.service_group.get', array('tree' => '1', 'result' => 'service_group')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff_service/tariff_service_catalog_form.tpl'));
	}
}}

?>