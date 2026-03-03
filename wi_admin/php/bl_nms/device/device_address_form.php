<?php

namespace bl_nms\device{
class device_address_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
//		$api->smarty->assign($api->exec('bl_nms.device.get', $_POST['device']));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_address_form.tpl'));
	}

}}

?>
