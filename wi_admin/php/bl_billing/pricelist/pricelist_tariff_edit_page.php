<?php

namespace bl_billing\pricelist{
class pricelist_tariff_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.PRICELIST.GET');
		//
		$tariff_group_id= $_POST['tariff_group_id'];
		$pricelist_id= $_POST['pricelist_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.tariff_group.get', array('id' => $tariff_group_id, 'result' => 'tariff_group')));
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('tariff_group_id' => $tariff_group_id)));
		$api->smarty->assign($api->exec('bl_billing.pricelist_tariff.get', array('pricelist_id' => $pricelist_id, 'result' => 'tariff')));
		//
		//
		return array('html' => $api->smarty->fetch('bl_billing/pricelist/pricelist_tariff_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.PRICELIST.SET');
		//
		return array('data' => $api->exec('bl_billing.pricelist_tariff.set', $_POST['pricelist_tariff']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.PRICELIST.SET');
		//
		return array('data' => $api->exec('bl_billing.pricelist_tariff.del',
			array('pricelist_id' => $_POST['pricelist_id'], 'tariff_id' => $_POST['tariff_id'])));
	}
}}

?>
