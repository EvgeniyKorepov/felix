<?php

namespace bl_nms\device{
class device_edit_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.device.get', $_POST['device']));
		$api->smarty->assign($api->exec('bl_nms.device_sensor.get', array('device_id' => $_POST['device']['id'])));
		$api->smarty->assign($api->exec('bl_nms.snmp_profile.get'));
		$api->smarty->assign($api->exec('bl_nms.map.get'));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_type', 'sensor_state'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$device_id= $_POST['device']['id'];
		//
		$device_id
			?$api->require_priv('BL_NMS.DEVICE.SET')
			:$api->require_priv('BL_NMS.DEVICE.NEW');
		//
		return array('data' => $api->exec('bl_nms.device.set', $_POST['device']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.DEVICE.DEL');
		//
		return array('data' => $api->exec('bl_nms.device.del', $_POST['device']));
	}


}}

?>
