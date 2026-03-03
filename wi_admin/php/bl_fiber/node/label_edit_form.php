<?php

namespace bl_fiber\node{
class label_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_fiber/node/label_edit_form.tpl'));
	}

}}

?>
