<?php

namespace bl_oms\work_order{
class work_order_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_oms.task.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_oms.work_order_status.get'));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'work_order_select', 'param' => 'work_order_select')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_oms/work_order/work_order_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.work_order.get', $_POST['work_order_select']));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'work_order_select', 'param' => 'work_order_select')));
		return array('html' => $api->smarty->fetch('bl_oms/work_order/work_order_select_result.tpl'));
	}

}}

?>
