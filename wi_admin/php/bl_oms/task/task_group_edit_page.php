<?php

namespace bl_oms\task{
class task_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.task_group.get', $_POST['task_group']));
		$api->smarty->assign('task_group_', $api->exec('bl_oms.task_group.get')['task_group']);
		//
		return array('html' => $api->smarty->fetch('bl_oms/task/task_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$task_group_id= $_POST['task_group']['id'];
		//
		$task_group_id
			?$api->require_priv('BL_OMS.TP.TASK_TYPE.SET')
			:$api->require_priv('BL_OMS.TP.TASK_TYPE.NEW');
		//
		$result= $api->exec('bl_oms.task_group.set', $_POST['task_group']);
		if (!$task_group_id) $task_group_id= $result['task_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.task_group.get', array('id' => $task_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_oms.task_group.del', $_POST['task_group']));
	}


}}

?>
