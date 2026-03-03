<?php

namespace bl_nms\alert{
class alert_edit_info_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.ALERT.SET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.alert.get', $_POST['alert']));
		//
		return array('html' => $api->smarty->fetch('bl_nms/alert/alert_edit_info_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_NMS.ALERT.SET');
		//
		return array('data' => $api->exec('bl_nms.alert.set', $_POST['alert']));
	}

}}

?>
