<?php

namespace pon_manager{
class onu_info_form
{
	static function API_get($api)
	{
		$api->require_priv('PON_MANAGER.ONU.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if ($_POST['connection'])
		{
			$result= $api->exec('pon_manager.onu.locate',
				array(
					'serial_number' => $_POST['connection']['data']['sn'],
					'mac' => $_POST['connection']['data']['mac'],
					'pon_device_ip' => $_POST['connection']['data']['ip']));
			$api->smarty->assign($result);
			//
			$api->smarty->assign($api->exec('pon_manager.pon_device.get', array('id' => $result['onu']['pon_device_id'])));
		}
		else if ($_POST['onu']) {
			$api->smarty->assign($api->exec('pon_manager.pon_device.get', array('id' => $_POST['onu']['pon_device_id'])));
		}
		//
		return array('html' => $api->smarty->fetch('pon_manager/onu_info_form.tpl'));
	}

}}

?>
