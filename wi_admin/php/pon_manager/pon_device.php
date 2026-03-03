<?php

namespace pon_manager{
class pon_device
{
	static function API_get_onu_list($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'get_onu_list';
		$result= $api->exec('pon_manager.pon_device.ctl', $_POST['onu']);
		$result['errstr']= '';
		//
		$result['fiber_link']= 0;
		$r= $api->get_priv(array('BL_FIBER.MAP.GET'));
		if (@$r['admin_session']['admin_priv']['BL_FIBER.MAP.GET']) {
			$result['fiber_link']= 1;
		}
		//
		return array('data' => $result);
	}

	static function API_get_onu_info($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'get_onu_info';
		$result= $api->exec('pon_manager.pon_device.ctl', $_POST['onu']);
		$result['errstr']= '';
		//
		$result['fiber_link']= 0;
		$r= $api->get_priv(array('BL_FIBER.MAP.GET'));
		if (@$r['admin_session']['admin_priv']['BL_FIBER.MAP.GET']) {
			$result['fiber_link']= 1;
		}
		//
		return array('data' => $result);
	}

	static function API_reboot_onu($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'reboot_onu';
		return array('data' => $api->exec('pon_manager.pon_device.ctl', $_POST['onu']));
	}

	static function API_get_onu_config($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'get_onu_config';
		$result= $api->exec('pon_manager.pon_device.ctl', $_POST['onu']);
		$result['errstr']= '';
		return array('data' => $result);
	}

	static function API_add_onu_config($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'add_onu_config';
		return array('data' => $api->exec('pon_manager.pon_device.ctl', $_POST['onu']));
	}

	static function API_del_onu_config($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'del_onu_config';
		return array('data' => $api->exec('pon_manager.pon_device.ctl', $_POST['onu']));
	}

	static function API_reconfig_onu($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'reconfig_onu';
		return array('data' => $api->exec('pon_manager.pon_device.ctl', $_POST['onu']));
	}

	static function API_set_onu_description($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$_POST['onu']['cmd']= 'set_onu_description';
		return array('data' => $api->exec('pon_manager.pon_device.ctl', $_POST['onu']));
	}

}}

?>
