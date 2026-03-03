<?php

namespace service_custom{
class config
{
	const CUSTOM_HANDLER_DIRECTORY='/var/lib/felix/service_custom/custom_handler';

	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		if (array_key_exists('custom_handler', $_POST))
		{
			$api->smarty->assign('custom_handler', $_POST['custom_handler']);
			//
			$filename= array_diff(scandir(self::CUSTOM_HANDLER_DIRECTORY), array('.', '..'));
			$api->smarty->assign('filename', $filename);
			//
			return array('html' => $api->smarty->fetch('service_custom/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('service_custom/config/module_edit_page.tpl'));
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
