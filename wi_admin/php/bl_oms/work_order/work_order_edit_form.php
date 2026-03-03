<?php

namespace bl_oms\work_order{
class work_order_edit_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		$work_order_id= $_POST['work_order']['id'];
		//
		$api->smarty->assign($api->exec('bl_oms.work_order.get', $_POST['work_order']));
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('tree' => '1')));
		if ($_POST['work_order']['id'])	$api->smarty->assign($api->exec('bl_oms.work_order_task.get', array('work_order_id' => $_POST['work_order']['id'])));
		$api->smarty->assign($api->exec('bl_oms.task.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_oms/work_order/work_order_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$work_order_id= $_POST['work_order']['id'];
		//
		$work_order_id
			?$api->require_priv('BL_OMS.WORK_ORDER.SET')
			:$api->require_priv('BL_OMS.WORK_ORDER.NEW');
		//
		$_POST['work_order']['admin_id']= $api->admin_id;
		return array('data' => $api->exec('bl_oms.work_order.set', $_POST['work_order']));
	}


}}

?>
