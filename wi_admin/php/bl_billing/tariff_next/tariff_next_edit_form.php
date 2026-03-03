<?php

namespace bl_billing\tariff_next{
class tariff_next_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$tariff_id= $_POST['tariff_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $tariff_id)));
		$tariff_tree= $api->exec('bl_billing.tariff.get', array('tree' => '1')); // дерево тарифов
		$api->smarty->assign('tariff_tree', $tariff_tree);
		//
		return array('html' => $api->smarty->fetch('bl_billing/tariff_next/tariff_next_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.TARIFF.SET');
		//
		$tariff= $_POST['tariff'];
		$tariff_id= $tariff['id'];
		$next_tariff_id= $tariff['next_tariff_id'];
		$next_method= $tariff['next_method'];
		$old_next_method= $tariff['old_next_method'];
		if ($tariff_id) {
			$params= [
				'id' => $tariff_id
			];
			if ($old_next_method == '1') {
				$params['next_tariff_id']= 0;
				$params['next_in_period']= 0;
			}
			else if ($old_next_method == '2') {
				$params['on_block_tariff_id']= 0;
			}
			//
			if ($next_method == '1') {
				//
				$params['next_tariff_id']= $next_tariff_id;
				$params['next_in_period']= $tariff['next_in_period'];
			}
			else if ($next_method == '2') {
				//
				$params['on_block_tariff_id']= $next_tariff_id;
			}
			//
			//
			return array('data' => $api->exec('bl_billing.tariff.set', $params));
		}
	}

}}

?>
