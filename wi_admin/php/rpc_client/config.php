<?php

namespace rpc_client{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		if (array_key_exists('rpc_client', $_POST))
		{
			$api->smarty->assign('rpc_client', $_POST['rpc_client']);
			return array('html' => $api->smarty->fetch('rpc_client/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('rpc_client/config/module_edit_page.tpl'));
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
