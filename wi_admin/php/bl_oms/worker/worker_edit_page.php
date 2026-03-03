<?php

namespace bl_oms\worker{
class worker_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORKER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.worker.get', $_POST['worker']));
		$api->smarty->assign($api->exec('bl_oms.worker_group.get'));
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/worker/worker_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$worker_id= $_POST['worker']['id'];
		//
		$worker_id
			?$api->require_priv('BL_OMS.WORKER.SET')
			:$api->require_priv('BL_OMS.WORKER.NEW');
		//
		if ($worker_id)
		{
			$worker_params= $api->exec('bl_oms.worker.get', array('id' => $worker_id))['worker']['params'];
			$worker_params['admin_id']= $_POST['worker']['params']['admin_id'];
			$_POST['worker']['params']= $worker_params;
		}
		//
		$result= $api->exec('bl_oms.worker.set', $_POST['worker']);
		if (!$worker_id) $worker_id= $result['worker']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.worker.get', array('id' => $worker_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.WORKER.DEL');
		//
		return array('data' => $api->exec('bl_oms.worker.del', $_POST['worker']));
	}


}}

?>
