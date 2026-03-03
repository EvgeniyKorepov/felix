<?php

namespace bl_oms\task{
class task_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.TASK_TYPE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_oms.task.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/task/task_catalog_form.tpl'));
	}


}}

?>
