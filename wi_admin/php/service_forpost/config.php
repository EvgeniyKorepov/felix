<?php

namespace service_forpost{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		if (array_key_exists('forpost_config', $_POST))
		{
			$api->smarty->assign('forpost_config', $_POST['forpost_config']);
			return array('html' => $api->smarty->fetch('service_forpost/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('service_forpost/config/module_edit_page.tpl'));
		}

	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}


}}

?>
