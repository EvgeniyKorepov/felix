<?php

namespace pm_qiwi_wallet{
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
			return array('html' => $api->smarty->fetch('pm_qiwi_wallet/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('pm_qiwi_wallet/config/module_edit_page.tpl'));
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
