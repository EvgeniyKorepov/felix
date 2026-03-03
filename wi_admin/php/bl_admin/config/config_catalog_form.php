<?php

namespace bl_admin\config{
class config_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.config.get'));
		$api->smarty->assign($api->exec('bl_admin.config_status.get'));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group', 'module_config'))));
		//
		return ['html' => $api->smarty->fetch('bl_admin/config/config_catalog_form.tpl')];
	}

	static function API_apply($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.APPLY');
		//
		return array('data' => $api->exec('bl_admin.config.apply'));
	}
}}

?>
