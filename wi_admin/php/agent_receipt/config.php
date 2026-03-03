<?php

namespace agent_receipt{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$component= $_POST['component'];
		$api->smarty->assign('index', $_POST['index']);
		//
		$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '1')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('personal_account_type'))));
		//
		if (array_key_exists('gateway', $_POST))
		{
			$api->smarty->assign('gateway', $_POST['gateway']);
			if ($component == 'payment_type_table')
				return array('html' => $api->smarty->fetch('agent_receipt/config/payment_type_table.tpl'));
			else
				return array('html' => $api->smarty->fetch('agent_receipt/config/module_edit_form.tpl'));
		}
		else
		{
			$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
			//
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group'))));
			//
			return array('html' => $api->smarty->fetch('agent_receipt/config/module_edit_page.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}

	static function API_get_payment_type($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '1')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('personal_account_type'))));
		return array('html' => $api->smarty->fetch('agent_receipt/config/payment_type_select_form.tpl'));
	}

}}

?>
