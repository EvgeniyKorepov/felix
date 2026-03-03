<?php

namespace bl_oms\task{
class task_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.task.get', $_POST['task']));
		$api->smarty->assign($api->exec('bl_oms.task_group.get'));
		//
		if ($_POST['task']['id'])
			$api->smarty->assign($api->exec('bl_oms.task_material.get', array('task_id' => $_POST['task']['id'])));
		//
		return array('html' => $api->smarty->fetch('bl_oms/task/task_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$task_id= $_POST['task']['id'];
		//
		$task_id
			?$api->require_priv('BL_OMS.TP.TASK_TYPE.SET')
			:$api->require_priv('BL_OMS.TP.TASK_TYPE.NEW');
		//
		$result= $api->exec('bl_oms.task.set', $_POST['task']);
		if (!$task_id) $task_id= $result['task']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.task.get', array('id' => $task_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_oms.task.del', $_POST['task']));
	}


}}

?>
