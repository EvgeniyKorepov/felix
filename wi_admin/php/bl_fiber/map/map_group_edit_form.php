<?php

namespace bl_fiber\map{
class map_group_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.map_group.get', $_POST['map_group']));
		$api->smarty->assign('map_group_', $api->exec('bl_fiber.map_group.get')['map_group']);
		//
		return array('html' => $api->smarty->fetch('bl_fiber/map/map_group_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$map_group_id= $_POST['map_group']['id'];
		//
		$map_group_id
			?$api->require_priv('BL_FIBER.MAP.SET')
			:$api->require_priv('BL_FIBER.MAP.NEW');
		//
		$result= $api->exec('bl_fiber.map_group.set', $_POST['map_group']);
		if (!$map_group_id) $map_group_id= $result['map_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.map_group.get', array('id' => $map_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.MAP.DEL');
		//
		return array('data' => $api->exec('bl_fiber.map_group.del', $_POST['map_group']));
	}

}}

?>
