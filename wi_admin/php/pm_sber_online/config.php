<?php

namespace pm_sber_online{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		$component= $_POST['component'];
		//
		$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '1')));
		if ($_POST['daemon_name'])
			$api->smarty->assign('payment_server', $api->exec('bl_admin.module_config.get',
				array('daemon_name' => $_POST['daemon_name'], 'module_name' => 'payment_server'))['module_config']['payment_server']);
		//
		if (array_key_exists('payment_service', $_POST))
		{
			$api->smarty->assign('payment_service', $_POST['payment_service']);
			if ($component == 'field_table')
				return array('html' => $api->smarty->fetch('pm_sber_online/config/field_table.tpl'));
			//
			return array('html' => $api->smarty->fetch('pm_sber_online/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('pm_sber_online/config/module_edit_page.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}

	static function API_field_form($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		return array('html' => $api->smarty->fetch('pm_sber_online/config/field_form.tpl'));
	}

}}

?>
