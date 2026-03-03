<?php

namespace bl_oms\task_material{
class task_material_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.GET');
		//
		$material_group_id= $_POST['material_group_id'];
		//
		$api->smarty->assign($api->exec('bl_oms.material_group.get', array('id' => $material_group_id, 'result' => 'material_group')));
		$api->smarty->assign($api->exec('bl_oms.material.get', array('material_group_id' => $material_group_id)));
		//
		$api->smarty->assign($api->exec('bl_oms.task_material.get', array('task_id' => $_POST['task_id'])));
		//
		return array('html' => $api->smarty->fetch('bl_oms/task_material/task_material_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.SET');
		//
		return array('data' => $api->exec('bl_oms.task_material.set', array('task_id' => $_POST['task_id'], 'material' => $_POST['material'])));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_oms.task_material.del', array('id' => $_POST['task_material_id'], 'task_id' => $_POST['task_id'])));
	}


}}

?>
