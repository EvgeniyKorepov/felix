<?php

namespace bl_billing\tariff_service{
class tariff_service_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.GET');
		//
		$service_group_id= $_POST['service_group_id'];
		$tariff_id= $_POST['tariff_id'];
		$tariff_currency= $_POST['tariff_currency'];
		//
		$api->smarty->assign($api->exec('bl_billing.service_group.get', array('id' => $service_group_id, 'result' => 'service_group')));
		$api->smarty->assign($api->exec('bl_billing.service.get', array('service_group_id' => $service_group_id, 'currency' => $tariff_currency)));
		$api->smarty->assign(array('service_' => $api->exec('bl_billing.tariff_service.get', array('tariff_id' => $tariff_id))['service']));
		//
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get',
			array('name' => array('currency', 'service_visibility', 'service_permissions', 'service_period_limit', 'service_auto_attach'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff_service/tariff_service_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.SET');
		//
		$tariff_id= $_POST['tariff_id'];
		$service= $_POST['service'];
		//
		return array('data' => $api->exec('bl_billing.tariff_service.set', array('tariff_id' => $tariff_id, 'service' => $service)));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.SET');
		//
		$tariff_id= $_POST['tariff_id'];
		$service_id= $_POST['service_id'];
		//
		return array('data' => $api->exec('bl_billing.tariff_service.del', array('tariff_id' => $tariff_id, 'service_id' => $service_id)));
	}
}}

?>
