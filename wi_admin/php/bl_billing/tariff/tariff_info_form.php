<?php

namespace bl_billing\tariff{
class tariff_info_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.tariff.get', $_POST['tariff']));
		$tariff_group_id= $api->smarty->getTemplateVars('tariff')['tariff_group_id'];
		if ($tariff_group_id)
			$api->smarty->assign($api->exec('bl_billing.tariff_group.get', array('id' => $tariff_group_id)));
		$next_tariff_id= $api->smarty->getTemplateVars('tariff')['next_tariff_id'];
		$api->smarty->assign('next_tariff', $api->exec('bl_billing.tariff.get', array('id' => $next_tariff_id))['tariff']);
		if ($_POST['tariff']['id']) $api->smarty->assign($api->exec('bl_billing.tariff_service.get', array('tariff_id' => $_POST['tariff']['id'])));
		//
		$api->smarty->assign($api->exec('bl_billing.service_group.get', array('result' => 'service_group', 'tariff_service_group' => '1')));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get',
			array('name' => array('currency', 'service_visibility', 'service_permissions', 'service_period_limit', 'service_auto_attach'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff/tariff_info_form.tpl'));
	}


}}

?>
