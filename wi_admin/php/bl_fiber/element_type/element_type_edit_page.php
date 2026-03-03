<?php

namespace bl_fiber\element_type{
class element_type_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.ELEMENT_TYPE.GET');
		//
		$element_type= $api->exec('bl_fiber.element_type.get', $_POST['element_type'])['element_type'];
		if ($_POST['element_class_id']) $element_type['element_class_id']= $_POST['element_class_id'];
		$api->smarty->assign('element_type', $element_type);
		$api->smarty->assign($api->exec('bl_fiber.element_type_group.get'));
		//
		$api->smarty->assign($api->exec('bl_fiber.settings.get', array('name' => ['element_class', 'fiber_color'])));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/element_type/element_type_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$element_type_id= $_POST['element_type']['id'];
		//
		$element_type_id
			?$api->require_priv('BL_FIBER.ELEMENT_TYPE.SET')
			:$api->require_priv('BL_FIBER.ELEMENT_TYPE.NEW');
		//
		$result= $api->exec('bl_fiber.element_type.set', $_POST['element_type']);
		if (!$element_type_id) $element_type_id= $result['element_type']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.element_type.get', array('id' => $element_type_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.ELEMENT_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_fiber.element_type.del', $_POST['element_type']));
	}

	static function API_copy($api)
	{
		$api->require_priv('BL_FIBER.ELEMENT_TYPE.NEW');
		//
		$result= $api->exec('bl_fiber.element_type.copy', $_POST['element_type']);
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.element_type.get', array('id' => $result['element_type']['id']))));
	}


}}

?>
