<?php

namespace bl_oms\worker{
class worker_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORKER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.worker_group.get', $_POST['worker_group']));
		$api->smarty->assign('worker_group_', $api->exec('bl_oms.worker_group.get')['worker_group']);
		//
		return array('html' => $api->smarty->fetch('bl_oms/worker/worker_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$worker_group_id= $_POST['worker_group']['id'];
		//
		$worker_group_id
			?$api->require_priv('BL_OMS.WORKER.SET')
			:$api->require_priv('BL_OMS.WORKER.NEW');
		//
		$result= $api->exec('bl_oms.worker_group.set', $_POST['worker_group']);
		if (!$worker_group_id) $worker_group_id= $result['worker_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.worker_group.get', array('id' => $worker_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.WORKER.DEL');
		//
		return array('data' => $api->exec('bl_oms.worker_group.del', $_POST['worker_group']));
	}


}}

?>
