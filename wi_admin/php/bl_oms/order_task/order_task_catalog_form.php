<?php

namespace bl_oms\order_task{
class order_task_catalog_form
{
	static function API_get($api)
	{
		$order_id= $_POST['order_id'];
		if ($order_id) $api->require_priv('BL_OMS.ORDER.GET');
		else $api->require_priv('BL_OMS.TP.ORDER_TYPE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_oms.task.get', array('tree' => '1', 'result' => 'task_group')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/order_task/order_task_catalog_form.tpl'));
	}
}}

?>