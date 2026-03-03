<?php

namespace bl_oms\worker{
class worker_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORKER.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/worker/worker_catalog_form.tpl'));
	}


}}

?>
