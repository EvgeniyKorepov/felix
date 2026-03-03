<?php

namespace sorm\log{
class log_select_form
{
	static function API_get($api)
	{
		$api->require_priv('SORM.LOG.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'sorm_log_select', 'param' => 'sorm_log_select')));
		$api->smarty->assign($api->exec('sorm.settings.get', array('name' => array('upload_status'))));
		$api->smarty->assign($api->exec('sorm.sorm_system.get'));
		$api->smarty->assign($api->exec('sorm.registry.get', array('names' => '1')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('sorm/log/log_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('SORM.LOG.GET');
		//
		$api->smarty->assign($api->exec('sorm.log.get', $_POST['log_select']));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'sorm_log_select', 'param' => 'sorm_log_select')));
		$api->smarty->assign($api->exec('sorm.settings.get', array('name' => array('upload_status'))));
		$api->smarty->assign($api->exec('sorm.sorm_system.get'));
		$api->smarty->assign($api->exec('sorm.registry.get', array('names' => '1')));
		//
		return array('html' => $api->smarty->fetch('sorm/log/log_select_result.tpl'));
	}

}}

?>
