<?php

namespace bl_fiber\element_type{
class element_type_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.ELEMENT_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_fiber.element_type_group.get', $_POST['element_type_group']));
		$api->smarty->assign('element_type_group_', $api->exec('bl_fiber.element_type_group.get')['element_type_group']);
		//
		return array('html' => $api->smarty->fetch('bl_fiber/element_type/element_type_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$element_type_group_id= $_POST['element_type_group']['id'];
		//
		$element_type_group_id
			?$api->require_priv('BL_FIBER.ELEMENT_TYPE.SET')
			:$api->require_priv('BL_FIBER.ELEMENT_TYPE.NEW');
		//
		$result= $api->exec('bl_fiber.element_type_group.set', $_POST['element_type_group']);
		if (!$element_type_group_id) $element_type_group_id= $result['element_type_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_fiber.element_type_group.get', array('id' => $element_type_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.ELEMENT_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_fiber.element_type_group.del', $_POST['element_type_group']));
	}


}}

?>
