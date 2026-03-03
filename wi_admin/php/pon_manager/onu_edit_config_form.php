<?php

namespace pon_manager{
class onu_edit_config_form
{
	static function API_get($api)
	{
		$api->require_priv('PON_MANAGER.ONU.CTL/RECONFIG');
		//
		$api->smarty->assign($api->exec('pon_manager.config_tmpl.get',
			array('pon_device_id' => $_POST['onu']['pon_device_id'], 'config_tmpl_type' => '1', 'result' => 'config_tmpl')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('pon_manager/onu_edit_config_form.tpl'));
	}

}}

?>
