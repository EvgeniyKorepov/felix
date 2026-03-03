<?php

namespace bl_admin\config{
class config_save_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return ['html' => $api->smarty->fetch('bl_admin/config/config_save_form.tpl')];
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.CONFIG.SET');
		//
		return array('data' => $api->exec('bl_admin.config.copy', $_POST));
	}

}}

?>
