<?php

namespace bl_fiber\node{
class node_file_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_fiber.node_file.get', array('id' => $_POST['node_file']['id'])));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/node/node_file_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		return array('data' => $api->exec('bl_fiber.node_file.set', $_POST['node_file']));
	}

}}

?>
