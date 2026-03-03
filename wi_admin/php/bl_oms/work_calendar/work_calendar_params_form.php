<?php

namespace bl_oms\work_calendar{
class work_calendar_params_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_CALENDAR.GET');
		//
		$worker_id= $_POST['work_calendar_params']['worker_id'];
		$result= $api->exec('bl_oms.work_calendar_params.get', $_POST['work_calendar_params']);
		if (!$result['work_calendar_params']) $result['work_calendar_params']= $_POST['work_calendar_params'];
		if ($worker_id)
		{
			$api->smarty->assign($api->exec('bl_oms.worker.get', array('id' => $worker_id)));
		}
		$api->smarty->assign($result);
		//
		return array('html' => $api->smarty->fetch('bl_oms/work_calendar/work_calendar_params_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_OMS.WORK_CALENDAR.SET');
		//
		$_POST['work_calendar_params']['params']['schedule']= $_POST['schedule'];
		//
		return array('data' => $api->exec('bl_oms.work_calendar_params.set', $_POST['work_calendar_params']));
	}

}}

?>
