<?php

namespace agent_dhcp{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		if (array_key_exists('dhcpd', $_POST))
		{
			$api->smarty->assign('dhcpd', $_POST['dhcpd']);
			$api->smarty->assign($api->exec('bl_admin.config_template.get', array('module_name' => 'agent_dhcp')));
			return array('html' => $api->smarty->fetch('agent_dhcp/config/module_edit_form.tpl'));
		}
		else if (array_key_exists('config_template', $_POST))
		{
			$filename= $_POST['config_template']['filename'];
			if ($filename)
			{
				$api->smarty->assign($api->exec('bl_admin.config_template.get', array('filename' => $filename, 'module_name' => 'agent_dhcp')));
				if ($_POST['config_template']['copy'])
				{
					$api->smarty->assign('type', 'save');
				}
				else
					$api->smarty->assign('filename', $filename);
			}
			else
			{
				$api->smarty->assign('config_template', '');
			}
			return array('html' => $api->smarty->fetch('agent_dhcp/config/config_template_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			$api->smarty->assign($api->exec('bl_admin.config_template.get', array('module_name' => 'agent_dhcp')));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('agent_dhcp/config/module_edit_page.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}

	static function API_set_config_template($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		$_POST['module_name']= 'agent_dhcp';
		$_POST['config_template']= str_replace("\r", "", $_POST['config_template']);
		return array('data' => $api->exec('bl_admin.config_template.set', $_POST));
	}

	static function API_del_config_template($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		$_POST['module_name']= 'agent_dhcp';
		return array('data' => $api->exec('bl_admin.config_template.del', $_POST));
	}


}}

?>
