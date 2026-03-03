<?php

namespace bl_nms\alert{
class alert_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.ALERT.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'alert_select', 'param' => 'alert_select')));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_type', 'sensor_state'))));
		$api->smarty->assign($api->exec('bl_nms.sensor.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/alert/alert_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_NMS.ALERT.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.alert.get', $_POST['alert_select']));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'alert_select', 'param' => 'alert_select')));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_state'))));
		//
		return array('html' => $api->smarty->fetch('bl_nms/alert/alert_select_result.tpl'));
	}

}}

?>
