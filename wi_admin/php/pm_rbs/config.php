<?php

namespace pm_rbs{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '1')));
		//
		if (array_key_exists('payment_service', $_POST))
		{
			$api->smarty->assign('payment_service', $_POST['payment_service']);
			return array('html' => $api->smarty->fetch('pm_rbs/config/module_edit_form.tpl'));
		}
		else if (array_key_exists('url_template', $_POST))
		{
			$api->smarty->assign($api->exec('pm_rbs.settings.get', array('name' => 'url_template', 'param' => 'info')));

			return array('html' => $api->smarty->fetch('pm_rbs/config/template_select_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('pm_rbs/config/module_edit_page.tpl'));
		}
	}

	static function API_get_url_template($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('data' => $api->exec('pm_rbs.settings.get', array('name' => 'url_template', 'id' => $_POST['url_template_id'])));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}


}}

?>
