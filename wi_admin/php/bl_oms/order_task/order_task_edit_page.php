<?php

namespace bl_oms\order_task{
class order_task_edit_page
{
	static function API_get($api)
	{
		$task_group_id= $_POST['task_group_id'];
		$order_type_id= $_POST['order_type_id'];
		$order_id= $_POST['order_id'];
		//
		$api->smarty->assign($api->exec('bl_oms.task_group.get', array('id' => $task_group_id, 'result' => 'task_group')));
		$api->smarty->assign($api->exec('bl_oms.task.get', array('task_group_id' => $task_group_id)));
		//
		if ($order_id)
		{
			$api->require_priv('BL_OMS.ORDER.GET');
			$api->smarty->assign($api->exec('bl_oms.order_task.get', array('order_id' => $order_id)));
		}
		else if ($order_type_id)
		{
			$api->require_priv('BL_OMS.TP.ORDER_TYPE.GET');
			$api->smarty->assign($api->exec('bl_oms.order_type_task.get', array('order_type_id' => $order_type_id)));
		}
		//
		return array('html' => $api->smarty->fetch('bl_oms/order_task/order_task_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$order_type_id= $_POST['order_type_id'];
		$order_id= $_POST['order_id'];
		//
		if ($order_id)
		{
			$api->require_priv('BL_OMS.ORDER.ADD_TASK');
			return array('data' => $api->exec('bl_oms.order_task.set', array('order_id' => $order_id, 'task' => $_POST['task'])));
		}
		else if ($order_type_id)
		{
			$api->require_priv('BL_OMS.TP.ORDER_TYPE.SET');
			return array('data' => $api->exec('bl_oms.order_type_task.set', array('order_type_id' => $order_type_id, 'task' => $_POST['task'])));
		}
	}

	static function API_del($api)
	{
		$order_type_id= $_POST['order_type_id'];
		$order_id= $_POST['order_id'];
		//
		if ($order_id)
		{
			$api->require_priv('BL_OMS.ORDER.DEL_TASK');
			return array('data' => $api->exec('bl_oms.order_task.del',
				array('id' => $_POST['order_task_id'], 'order_id' => $order_id)));
		}
		else if ($order_type_id)
		{
			$api->require_priv('BL_OMS.TP.ORDER_TYPE.DEL');
			return array('data' => $api->exec('bl_oms.order_type_task.del',
				array('id' => $_POST['order_type_task_id'], 'order_type_id' => $order_type_id)));
		}
	}


}}

?>
