<?php

namespace bl_fiber\element_type{
class element_type_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.ELEMENT_TYPE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.element_type.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/element_type/element_type_catalog_form.tpl'));
	}


}}

?>
