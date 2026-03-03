<?php

namespace bl_fiber\element{
class element_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign($api->exec('bl_fiber.element_type.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_fiber.settings.get', array('name' => ['element_class', 'fiber_color'])));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_fiber/element/element_edit_form.tpl'));
	}

}}

?>
