<?php

namespace bl_billing\pricelist{
class pricelist_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.PRICELIST.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.pricelist.get', $_POST['pricelist']));
		if ($_POST['pricelist']['id'])
			$api->smarty->assign($api->exec('bl_billing.pricelist_tariff.get', array('pricelist_id' => $_POST['pricelist']['id'])));
		$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => '0', 'result' => 'contract')));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/pricelist/pricelist_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$pricelist_id= $_POST['pricelist']['id'];
		//
		$pricelist_id
			?$api->require_priv('BL_BILLING.PRICELIST.SET')
			:$api->require_priv('BL_BILLING.PRICELIST.NEW');
		//
		$result= $api->exec('bl_billing.pricelist.set', $_POST['pricelist']);
		if (!$pricelist_id) $pricelist_id= $result['pricelist']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.pricelist.get', array('id' => $pricelist_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.PRICELIST.DEL');
		//
		return array('data' => $api->exec('bl_billing.pricelist.del', $_POST['pricelist']));
	}

}}

?>
