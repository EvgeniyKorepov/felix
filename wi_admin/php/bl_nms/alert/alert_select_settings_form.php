<?php

namespace bl_nms\alert{
class alert_select_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.ALERT.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'alert_select', 'param' => 'alert_select')));
		//
		return array('html' => $api->smarty->fetch('bl_nms/alert/alert_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_NMS.ALERT.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'alert_select', 'data' => $_POST['alert_select'])));
	}

}}

?>
