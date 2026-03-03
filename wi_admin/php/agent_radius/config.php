<?php

namespace agent_radius{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		if (array_key_exists('attribute', $_POST))
		{
			$api->smarty->assign('attribute', $_POST['attribute']);
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/attribute_edit_form.tpl'));
		}
		else if (array_key_exists('conditions', $_POST))
		{
			$api->smarty->assign('conditions', $_POST['conditions']);
			//
			$api->smarty->assign('win_id', $api->win_id());
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/conditions_edit_form.tpl'));
		}
		else if (array_key_exists('auth_on_block', $_POST))
		{
			$api->smarty->assign('auth_on_block', $_POST['auth_on_block']);
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/auth_on_block_edit_form.tpl'));
		}
		else if (array_key_exists('guest_data_saving', $_POST))
		{
			$api->smarty->assign('guest_data_saving', $_POST['guest_data_saving']);
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/guest_data_saving_form.tpl'));
		}
		else if (array_key_exists('guest_param', $_POST))
		{
			$api->smarty->assign('guest_param', $_POST['guest_param']);
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/guest_param_form.tpl'));
		}
		else if (array_key_exists('service_accounting', $_POST))
		{
			$api->smarty->assign('service_accounting', $_POST['service_accounting']);
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/service_accounting_edit_form.tpl'));
		}
		else if (array_key_exists('nas', $_POST))
		{
			$api->smarty->assign('nas', $_POST['nas']);
			//
			$api->smarty->assign('win_id', $api->win_id());
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/module_edit_form.tpl'));
		}
		else if (array_key_exists('nas_template', $_POST))
		{
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'nas_type')));
			//
			$nas_type_id= $_POST['nas_type_id'];
			//
			if ($nas_type_id) {
				$nas_template= [];
				$nas_template_= $api->exec('bl_admin.settings.get', array('name' => 'nas_template', 'param' => 'info'))['nas_template'];
				foreach ($nas_template_ as $id => $nt) {
					if (intval($id / 100) == $nas_type_id) {
						$nas_template[$id]= $nt;
					}
				}
				//
				$api->smarty->assign('nas_template', $nas_template);
			}

			return array('html' => $api->smarty->fetch('agent_radius/config/template_select_form.tpl'));
		}
		else if (array_key_exists('dhcp_server', $_POST))
		{
			$api->smarty->assign('dhcp_server', $_POST['dhcp_server']);
			//
			$api->smarty->assign('win_id', $api->win_id());
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('agent_radius/config/module_edit_page.tpl'));
		}
	}

	static function API_get_nas_template($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.get', array('name' => 'nas_template', 'id' => $_POST['nas_template_id'])));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}


}}

?>
