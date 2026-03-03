<?php

namespace bl_billing\tariff{
class tariff_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.tariff_group.get', $_POST['tariff_group']));
		$api->smarty->assign('tariff_group_', $api->exec('bl_billing.tariff_group.get')['tariff_group']);
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff/tariff_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$tariff_group_id= $_POST['tariff_group']['id'];
		//
		$tariff_group_id
			?$api->require_priv('BL_BILLING.TARIFF.SET')
			:$api->require_priv('BL_BILLING.TARIFF.NEW');
		//
		$result= $api->exec('bl_billing.tariff_group.set', $_POST['tariff_group']);
		if (!$tariff_group_id) $tariff_group_id= $result['tariff_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.tariff_group.get', array('id' => $tariff_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.DEL');
		//
		return array('data' => $api->exec('bl_billing.tariff_group.del', $_POST['tariff_group']));
	}


}}

?>
