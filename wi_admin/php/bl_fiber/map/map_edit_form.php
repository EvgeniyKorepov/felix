<?php

namespace bl_fiber\map{
class map_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.map.get', $_POST['map']));
		$api->smarty->assign($api->exec('bl_fiber.map_group.get'));
		$api->smarty->assign($api->exec('bl_fiber.node_type.get', array('get_data' => '1')));
		$api->smarty->assign($api->exec('bl_fiber.settings.get', array('name' => array('map_source'))));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/map/map_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$map_id= $_POST['map']['id'];
		//
		$map_id
			?$api->require_priv('BL_FIBER.MAP.SET')
			:$api->require_priv('BL_FIBER.MAP.NEW');
		//
		$result= $api->exec('bl_fiber.map.set', $_POST['map']);
		if (!$map_id) $map_id= $result['map']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.map.get', array('id' => $map_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.MAP.DEL');
		//
		return array('data' => $api->exec('bl_fiber.map.del', $_POST['map']));
	}

}}

?>
