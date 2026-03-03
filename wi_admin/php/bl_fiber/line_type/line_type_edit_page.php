<?php

namespace bl_fiber\line_type{
class line_type_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.LINE_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_fiber.line_type.get', $_POST['line_type']));
		$api->smarty->assign($api->exec('bl_fiber.line_type_group.get'));
		//
		$api->smarty->assign($api->exec('bl_fiber.settings.get', array('name' => 'fiber_color')));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/line_type/line_type_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$line_type_id= $_POST['line_type']['id'];
		//
		$line_type_id
			?$api->require_priv('BL_FIBER.LINE_TYPE.SET')
			:$api->require_priv('BL_FIBER.LINE_TYPE.NEW');
		//
		$result= $api->exec('bl_fiber.line_type.set', $_POST['line_type']);
		if (!$line_type_id) $line_type_id= $result['line_type']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.line_type.get', array('id' => $line_type_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.LINE_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_fiber.line_type.del', $_POST['line_type']));
	}

	static function API_copy($api)
	{
		$api->require_priv('BL_FIBER.LINE_TYPE.NEW');
		//
		$result= $api->exec('bl_fiber.line_type.copy', $_POST['line_type']);
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.line_type.get', array('id' => $result['line_type']['id']))));
	}

}}

?>
