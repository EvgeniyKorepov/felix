<?php

namespace bl_admin\config{
class config_load_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.config_list.get'));
		//
		return ['html' => $api->smarty->fetch('bl_admin/config/config_load_form.tpl')];
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.config.copy', $_POST));
	}

}}

?>
