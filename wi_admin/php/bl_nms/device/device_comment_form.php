<?php

namespace bl_nms\device{
class device_comment_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.device.get', $_POST['device']));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_comment_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_NMS.DEVICE.SET');
		//
		$device_id= $_POST['device']['id'];
		//
		return array('data' => $api->exec('bl_nms.device.set', $_POST['device']));
	}

}}

?>
