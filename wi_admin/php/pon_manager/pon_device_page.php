<?php

namespace pon_manager{
class pon_device_page
{
	static function API_get($api)
	{
		$result= $api->get_priv(array('PON_MANAGER.CONFIG_TMPL.GET'));
		$api->smarty->assign($result);
		//
		$pon_device_id= $_POST['pon_device']['id'];
		//
		if ($pon_device_id) {
			if ($result['admin_session']['admin_priv']['PON_MANAGER.CONFIG_TMPL.GET'])
			{
				$api->smarty->assign($api->exec('pon_manager.config_tmpl.get', array('pon_device_id' => $pon_device_id, 'config_tmpl_type' => '1')));
				$api->smarty->assign($api->exec('pon_manager.settings.get', array('name' => array('config_tmpl_type'))));
			}
			$api->smarty->assign($api->exec('pon_manager.pon_device.get', array('id' => $pon_device_id)));
		}
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('pon_manager/pon_device_page.tpl'));
	}


}}

?>
