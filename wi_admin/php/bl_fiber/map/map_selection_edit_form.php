<?php

namespace bl_fiber\map{
class map_selection_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.map_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/map/map_selection_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$node_ids= $_POST['node_id'];
		$line_ids= $_POST['line_id'];
		$map_id= $_POST['map_id'];
		// перемещаем узлы на заданную схему ВОЛС
		foreach ($node_ids as $id) {
			$api->exec('bl_fiber.node.set', array('id' => $id, 'map_id' => $map_id));
		}
		// перемещаем линии на заданную схему ВОЛС
		foreach ($line_ids as $id) {
			$api->exec('bl_fiber.line.set', array('id' => $id, 'map_id' => $map_id));
		}
		//
		return array('data' => array('errno' => '0'));
	}

}}

?>
