<?php

namespace agent_mikrotik{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if (array_key_exists('router', $_POST))
		{
			$api->smarty->assign('router', $_POST['router']);
			$api->smarty->assign($api->exec('agent_mikrotik.settings.get', array('name' => array('config_element_type'))));
			return array('html' => $api->smarty->fetch('agent_mikrotik/config/module_edit_form.tpl'));
		}
		else if (array_key_exists('mikrotik_template', $_POST))
		{
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'mikrotik_template', 'param' => 'info')));

			return array('html' => $api->smarty->fetch('agent_mikrotik/config/template_select_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('agent_mikrotik/config/module_edit_page.tpl'));
		}
	}

	static function API_get_sync_element($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign($api->exec('agent_mikrotik.settings.get', array('name' => array('config_element_type'))));
		//
		return array('html' => $api->smarty->fetch('agent_mikrotik/config/element_edit_form.tpl'));
	}

	static function API_get_mikrotik_template($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.get', array('name' => 'mikrotik_template', 'id' => $_POST['mikrotik_template_id'])));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}


}}

?>
