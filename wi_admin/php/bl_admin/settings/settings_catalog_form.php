<?php

namespace bl_admin\settings{
class settings_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.admin_priv.get', array('tree' => '1', 'priv_type_id' => '2', 'mark_available' => '1', 'check_config' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_admin/settings/settings_catalog_form.tpl'));
	}

}}

?>
