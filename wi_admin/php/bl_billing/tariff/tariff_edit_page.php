<?php

namespace bl_billing\tariff{
class tariff_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.GET');
		//
		$tariff_id= $_POST['tariff']['id'];
		//
		$api->smarty->assign($api->exec('bl_billing.tariff.get', $_POST['tariff']));
		$api->smarty->assign($api->exec('bl_billing.tariff_transition.get', array('from_tariff_id' => $tariff_id)));
		$tariff_tree= $api->exec('bl_billing.tariff.get', array('tree' => '1')); // дерево тарифов
		$api->smarty->assign('tariff_tree', $tariff_tree);
		$api->smarty->assign($api->exec('bl_billing.tariff_group.get'));
		$api->smarty->assign($api->exec('bl_billing.billing_scheme.get', array('scheme_type' => '1')));
		if ($_POST['tariff']['id']) $api->smarty->assign($api->exec('bl_billing.tariff_service.get', array('tariff_id' => $_POST['tariff']['id'])));
		if ($_POST['tariff']['contract_id']) $api->smarty->assign($api->exec('bl_billing.contract.get', array('id' => $_POST['tariff']['contract_id'])));
		$api->smarty->assign($api->exec('bl_billing.service_group.get', array('result' => 'service_group', 'tariff_service_group' => '1')));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get',
			array('name' => array('currency', 'service_visibility', 'service_permissions', 'service_period_limit', 'service_auto_attach'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff/tariff_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$tariff_id= $_POST['tariff']['id'];
		//
		$tariff_id
			?$api->require_priv('BL_BILLING.TARIFF.SET')
			:$api->require_priv('BL_BILLING.TARIFF.NEW');
		//
		$result= $api->exec('bl_billing.tariff.set', $_POST['tariff']);
		if (!$tariff_id) $tariff_id= $result['tariff']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.tariff.get', array('id' => $tariff_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.DEL');
		//
		return array('data' => $api->exec('bl_billing.tariff.del', $_POST['tariff']));
	}

	static function API_copy($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.NEW');
		//
		$result= $api->exec('bl_billing.tariff.copy', $_POST['tariff']);
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.tariff.get', array('id' => $result['tariff']['id']))));
	}

}}

?>
