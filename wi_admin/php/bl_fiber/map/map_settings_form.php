<?php

namespace bl_fiber\map{
class map_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$map_settings= $api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'map_settings', 'param' => 'map_settings'))['admin_settings']['map_settings'];
		$api->smarty->assign('map_settings', $map_settings);
		//
		$api->smarty->assign($api->exec('bl_fiber.settings.get', array('name' => array('map_source'))));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/map/map_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'map_settings', 'data' => $_POST['map_settings'])));
	}

}}

?>
