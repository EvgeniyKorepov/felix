<?php

namespace bl_fiber\line{
class line_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.line.get', $_POST['line']));
		$api->smarty->assign($api->exec('bl_fiber.line_type.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_fiber.settings.get', array('name' => 'fiber_color')));
		$api->smarty->assign($api->exec('bl_fiber.map_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/line/line_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$line_id= $_POST['line']['id'];
		if (!$line_id) return;
		//
		return array('data' => $api->exec('bl_fiber.line.set', $_POST['line']));
	}

	static function API_get_line_type($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.line_type.get', $_POST['line_type']));
		$api->smarty->assign($api->exec('bl_fiber.settings.get', array('name' => 'fiber_color')));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/line_type/line_type_table.tpl'));
	}

}}

?>
