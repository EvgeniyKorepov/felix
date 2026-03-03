<?php

namespace bl_fiber\line_type{
class line_type_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.LINE_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_fiber.line_type_group.get', $_POST['line_type_group']));
		$api->smarty->assign('line_type_group_', $api->exec('bl_fiber.line_type_group.get')['line_type_group']);
		//
		return array('html' => $api->smarty->fetch('bl_fiber/line_type/line_type_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$line_type_group_id= $_POST['line_type_group']['id'];
		//
		$line_type_group_id
			?$api->require_priv('BL_FIBER.LINE_TYPE.SET')
			:$api->require_priv('BL_FIBER.LINE_TYPE.NEW');
		//
		$result= $api->exec('bl_fiber.line_type_group.set', $_POST['line_type_group']);
		if (!$line_type_group_id) $line_type_group_id= $result['line_type_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.line_type_group.get', array('id' => $line_type_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.LINE_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_fiber.line_type_group.del', $_POST['line_type_group']));
	}


}}

?>
