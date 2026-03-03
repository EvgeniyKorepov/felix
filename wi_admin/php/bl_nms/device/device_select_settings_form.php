<?php

namespace bl_nms\device{
class device_select_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'device_select', 'param' => 'device_select')));
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'device_select', 'data' => $_POST['device_select'])));
	}

}}

?>
