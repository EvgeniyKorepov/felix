<?php

namespace pon_manager{
class pon_device_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('PON_MANAGER.PON_DEVICE.SET');
		//
		$api->smarty->assign($api->exec('pon_manager.pon_device.get', $_POST['pon_device']));
		$api->smarty->assign($api->exec('pon_manager.settings.get', array('name' => array('pon_device_model', 'snmp_version'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('pon_manager/pon_device_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$pon_device_id= $_POST['pon_device']['id'];
		//
		$pon_device_id
			?$api->require_priv('PON_MANAGER.PON_DEVICE.SET')
			:$api->require_priv('PON_MANAGER.PON_DEVICE.NEW');
		//
		$result= $api->exec('pon_manager.pon_device.set', $_POST['pon_device']);
		if (!$pon_device_id) $pon_device_id= $result['pon_device']['id'];
		//
		return array('data' => array_replace($result, $api->exec('pon_manager.pon_device.get', array('id' => $pon_device_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('PON_MANAGER.PON_DEVICE.DEL');
		//
		return array('data' => $api->exec('pon_manager.pon_device.del', $_POST['pon_device']));
	}

}}

?>
