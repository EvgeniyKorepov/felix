<?php

namespace bl_nms\sensor{
class sensor_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.SENSOR.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.sensor.get', $_POST['sensor']));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_type', 'sensor_state', 'notifier'))));
		//
		return array('html' => $api->smarty->fetch('bl_nms/sensor/sensor_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$sensor_id= $_POST['sensor']['id'];
		//
		$sensor_id
			?$api->require_priv('BL_NMS.SENSOR.SET')
			:$api->require_priv('BL_NMS.SENSOR.NEW');
		//
		$result= $api->exec('bl_nms.sensor.set', $_POST['sensor']);
		if (!$sensor_id) $sensor_id= $result['sensor']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_nms.sensor.get', array('id' => $sensor_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.SENSOR.DEL');
		//
		return array('data' => $api->exec('bl_nms.sensor.del', $_POST['sensor']));
	}

}}

?>
