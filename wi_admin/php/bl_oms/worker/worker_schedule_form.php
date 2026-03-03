<?php

namespace bl_oms\worker{
class worker_schedule_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORKER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('id' => $_POST['worker']['id'])));
		//
		return array('html' => $api->smarty->fetch('bl_oms/worker/worker_schedule_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_OMS.WORKER.SET');
		//
		$worker_id= $_POST['worker_id'];
		$wday= $_POST['wday'];
		$schedule= $_POST['schedule'];
		//
		if ($worker_id && $wday != '' && $schedule)
		{
			$worker_params= $api->exec('bl_oms.worker.get', array('id' => $worker_id))['worker']['params'];
			$worker_params['schedule'][$wday]= $schedule;
			return array('data' => $api->exec('bl_oms.worker.set', array('id' => $worker_id, 'params' => $worker_params)));
		}
		return array('data' => array('errno' => '-1'));
	}

}}

?>
