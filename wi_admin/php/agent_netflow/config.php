<?php

namespace agent_netflow{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		if (array_key_exists('agent_netflow', $_POST))
		{
			$api->smarty->assign('agent_netflow', $_POST['agent_netflow']);
			return array('html' => $api->smarty->fetch('agent_netflow/config/module_edit_form.tpl'));
		}
		else if (array_key_exists('rule', $_POST))
		{
			$api->smarty->assign('rule', $_POST['rule']);
			if ($module['service_inet']) $api->smarty->assign($api->exec('service_inet.settings.get', array('name' => 'service_inet_traffic_class')));
			return array('html' => $api->smarty->fetch('agent_netflow/config/module_edit_rule.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			if ($module['service_inet']) $api->smarty->assign($api->exec('service_inet.settings.get', array('name' => 'service_inet_traffic_class')));
			//
			return array('html' => $api->smarty->fetch('agent_netflow/config/module_edit_page.tpl'));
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
