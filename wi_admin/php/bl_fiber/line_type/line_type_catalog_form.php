<?php

namespace bl_fiber\line_type{
class line_type_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.LINE_TYPE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.line_type.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/line_type/line_type_catalog_form.tpl'));
	}


}}

?>
