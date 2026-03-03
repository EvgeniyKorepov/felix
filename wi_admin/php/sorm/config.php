<?php

namespace sorm{
class config
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign($api->exec('bl_billing.customer_group.get', array('extra_group' => 0)));
		//
		if (array_key_exists('sorm_system', $_POST)) {
			$api->smarty->assign('sorm_system', $_POST['sorm_system']);
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group', 'sorm_system_type'))));
			return array('html' => $api->smarty->fetch('sorm/config/module_edit_form.tpl'));
		}
		//
		$api->smarty->assign($api->exec('bl_admin.module_config.get', $_POST));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module', 'module_group', 'sorm_system_type'))));
		//
		return array('html' => $api->smarty->fetch('sorm/config/module_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.module_config.set', $_POST));
	}


}}

?>
