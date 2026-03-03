<?php

namespace notifier{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		$component= $_POST['component'];
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module_loaded', $module['notifier']);
		//
		if (array_key_exists('sms_gateway', $_POST))
		{
			$api->smarty->assign('sms_gateway', $_POST['sms_gateway']);
			if ($component == 'url_param_table')
				return array('html' => $api->smarty->fetch('notifier/config/url_param_table.tpl'));
			else if ($component == 'post_param_table')
				return array('html' => $api->smarty->fetch('notifier/config/post_param_table.tpl'));
			else if ($component == 'http_header_table')
				return array('html' => $api->smarty->fetch('notifier/config/http_header_table.tpl'));
			else
				return array('html' => $api->smarty->fetch('notifier/config/sms_gateway_form.tpl'));
		}
		if (array_key_exists('push_gateway', $_POST))
		{
			$api->smarty->assign('push_gateway', $_POST['push_gateway']);
			return array('html' => $api->smarty->fetch('notifier/config/push_gateway_form.tpl'));
		}
		if (array_key_exists('email_gateway', $_POST))
		{
			$api->smarty->assign('email_gateway', $_POST['email_gateway']);
			return array('html' => $api->smarty->fetch('notifier/config/email_gateway_form.tpl'));
		}
		if (array_key_exists('telegram_gateway', $_POST))
		{
			$api->smarty->assign('telegram_gateway', $_POST['telegram_gateway']);
			return array('html' => $api->smarty->fetch('notifier/config/telegram_gateway_form.tpl'));
		}
		else if (array_key_exists('gateway_template', $_POST))
		{
			$gateway_type= $_POST['gateway_type'];
			if ($gateway_type) $api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => $gateway_type.'_gateway_template', 'param' => 'info')));
			return array('html' => $api->smarty->fetch('notifier/config/template_select_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('notifier/config/module_edit_page.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}

	static function API_url_param_form($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('html' => $api->smarty->fetch('notifier/config/url_param_form.tpl'));
	}

	static function API_post_param_form($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('html' => $api->smarty->fetch('notifier/config/post_param_form.tpl'));
	}

	static function API_http_header_form($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('html' => $api->smarty->fetch('notifier/config/http_header_form.tpl'));
	}

	static function API_get_sms_gateway_template($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.get', array('name' => 'sms_gateway_template', 'id' => $_POST['gateway_template_id'])));
	}

	static function API_get_email_gateway_template($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.get', array('name' => 'email_gateway_template', 'id' => $_POST['gateway_template_id'])));
	}


}}

?>
