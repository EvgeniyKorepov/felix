<?php

namespace bl_fiber\map{
class map_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$fiber_node_id= $_POST['fiber_node_id'];
		if ($fiber_node_id)	$api->smarty->assign('selected_node_id', $fiber_node_id);
		//
		$fiber_map_id= $_POST['fiber_map_id'];
		if ($fiber_map_id) $api->smarty->assign('selected_map_id', $fiber_map_id);
		//
		$api->smarty->assign($api->exec('bl_fiber.map_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/map/map_catalog_form.tpl'));
	}

}}

?>
