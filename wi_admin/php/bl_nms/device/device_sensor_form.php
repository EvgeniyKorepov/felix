<?php

namespace bl_nms\device{
class device_sensor_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.device_sensor.get', $_POST['device_sensor']));
		$api->smarty->assign($api->exec('bl_nms.sensor.get'));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_type', 'sensor_state'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_sensor_form.tpl'));
	}

}}

?>
