<?php

namespace bl_admin\config{
class daemon_config_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.daemon_config.get', $_POST));
		//
		return array('html' => $api->smarty->fetch('bl_admin/config/daemon_config_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.daemon_config.set', $_POST));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.daemon_config.del', $_POST));
	}


}}

?>
