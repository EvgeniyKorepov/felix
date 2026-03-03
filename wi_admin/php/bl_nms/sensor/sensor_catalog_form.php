<?php

namespace bl_nms\sensor{
class sensor_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.SENSOR.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.sensor.get'));
		//
		return array('html' => $api->smarty->fetch('bl_nms/sensor/sensor_catalog_form.tpl'));
	}

}}

?>
