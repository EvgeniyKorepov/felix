<?php

namespace bl_admin\config{
class module_add_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
		$api->smarty->assign('module_config_params', $api->exec('bl_admin.settings.get', array('name' => 'module_config'))['module_config']);
		//
		return array('html' => $api->smarty->fetch('bl_admin/config/module_add_page.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}


}}

?>
