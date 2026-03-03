<?php

namespace bras_linux{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		if (array_key_exists('snat', $_POST))
		{
			$api->smarty->assign('snat', $_POST['snat']);
			return array('html' => $api->smarty->fetch('bras_linux/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));

			// список сетевых интерфейсов (+доп. информация)
			$result= shell_exec('ip address show');
			$interface_list= array();
			$interface= array();
			foreach (explode("\n", $result) as $line)
			{
				if (preg_match('/^[0-9]+:\s*(\S+):\s*/', $line, $match))
				{
					if ($interface)
					{
						array_push($interface_list, $interface);
						$interface= array();
					}
					$s= $match[1];
					$interface['interface']= preg_replace('/@.*/', '', $s);
					//
				}
				if (preg_match('/^[0-9]+:.*state\s*(\S*)/', $line, $match)) $interface['state']= $match[1];
				if (preg_match('/^\s*inet\s+(\S+)\s+/', $line, $match))
				{
					if (!$interface['ip']) $interface['ip']= array();
					array_push($interface['ip'], $match[1]);
				}
			}
			//
			if ($interface)
			{
				array_push($interface_list, $interface);
			}
			//
			$api->smarty->assign('interface_list', $interface_list);
			//
			return array('html' => $api->smarty->fetch('bras_linux/config/module_edit_page.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}

	static function API_set_script($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		$script= $_POST['script'];
		if ($script == 'start_script' || $script == 'stop_script')
		{
			$filename= ($script == 'start_script'?'bras_linux-start':'bras_linux-stop');
			$_POST['old_filename']= $filename;
			$_POST['module_name']= 'bras_linux';
			$_POST['add_info']= false;
			$_POST['config_template']= str_replace("\r", "", $_POST['config_template']);
			return array('data' => $api->exec('bl_admin.config_template.set', $_POST));
		}
	}

	static function API_get_script($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$script= $_POST['config_template']['script'];
		if ($script == 'start_script' || $script == 'stop_script')
		{
			$filename= ($script == 'start_script'?'bras_linux-start':'bras_linux-stop');
			$api->smarty->assign($api->exec('bl_admin.config_template.get', array('filename' => $filename, 'module_name' => 'bras_linux')));
			$api->smarty->assign('filename', $filename);
			$api->smarty->assign('script', $script);
			return array('html' => $api->smarty->fetch('bras_linux/config/script_edit_form.tpl'));
		}
	}


}}

?>
