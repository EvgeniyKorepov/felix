<?php

namespace bl_billing\service{
class service_tariff_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.tariff_group.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_billing.service.get', array('id' => $_POST['service_id'], 'result'=>'service')));
		$tariff_service= $api->exec('bl_billing.tariff_service.get', array('service_id' => $_POST['service_id'], 'result' => ''))['service'];
		$tariff_used= array();
		foreach ($tariff_service as $ts) {
			$tariff_used[$ts['tariff_id']]= '1';
		}
		$api->smarty->assign('tariff_used', $tariff_used);
		//
		return array('html' => $api->smarty->fetch('bl_billing/service/service_tariff_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.SET');
		//
		$service_id= $_POST['service_id'];
		$tariff_list= explode(' ', $_POST['tariff_list']);
		//
		$result= $api->exec('bl_billing.tariff_service.set', array('service_id' => $service_id, 'tariff' => $tariff_list));
		//
		return array('data' => $result);
	}



}}

?>
