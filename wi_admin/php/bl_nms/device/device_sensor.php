<?php

namespace bl_nms\device{
class device_sensor
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		return array('data' => $api->exec('bl_nms.device_sensor.get', $_POST['device_sensor']));
	}

}}

?>
