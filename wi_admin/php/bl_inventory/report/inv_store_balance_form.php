<?php

namespace bl_inventory\report{
class inv_store_balance_form
{
	// ф-я сравнения эл-тов массива по имени
	static function sort_by_name($l, $r)
	{
		if (!array_key_exists('name', $l)) return -1;
		if (!array_key_exists('name', $r)) return 1;

		// сравниваем как строки
		$L= $l['name'];
		$R= $r['name'];

    	return $L==$R?0:$L>$R;
	}

	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.REPORT.INV_STORE_BALANCE');
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_store.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/report/inv_store_balance_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_INVENTORY.REPORT.INV_STORE_BALANCE');
		//
		$report= $api->exec('bl_inventory.report.inv_store_balance.get', $_POST['inv_store_balance']);
		if (array_key_exists('inv_item_type_group', $report))
			usort($report['inv_item_type_group'], array('\bl_inventory\report\inv_store_balance_form','sort_by_name'));
		if (array_key_exists('inv_item_type', $report))
			usort($report['inv_item_type'], array('\bl_inventory\report\inv_store_balance_form','sort_by_name'));
		$api->smarty->assign($report);
		//
		return array('html' => $api->smarty->fetch('bl_inventory/report/inv_store_balance_result.tpl'));
	}


}}

?>
