<?php

namespace bl_admin\config{
class module_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
		$res= $api->exec('bl_admin.settings.get', array('name' => 'module_config', 'id' => $_POST['module_name'], 'param' => 'no_config_required'));
		$api->smarty->assign('no_config_required', $res['module_config']['no_config_required']);
		//
		return array('html' => $api->smarty->fetch('bl_admin/config/module_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.del', $_POST));
	}


}}

?>
