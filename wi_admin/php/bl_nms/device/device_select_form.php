<?php

namespace bl_nms\device{
class device_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'device_select', 'param' => 'device_select')));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_state'))));
		$api->smarty->assign($api->exec('bl_nms.map.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.device.get', $_POST['device_select']));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'device_select', 'param' => 'device_select')));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_state'))));
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_select_result.tpl'));
	}

}}

?>
