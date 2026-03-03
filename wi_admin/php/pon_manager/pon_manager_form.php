<?php

namespace pon_manager{
class pon_manager_form
{
	static function API_get($api)
	{
		$api->require_priv('PON_MANAGER.PON_DEVICE.GET');
//		$api->smarty->assign($api->get_priv(array('PON_MANAGER.PON_DEVICE.SET')));
		//
		$api->smarty->assign($api->exec('pon_manager.pon_device.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('pon_manager/pon_manager_form.tpl'));
	}


}}

?>
