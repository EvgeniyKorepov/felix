<?php

namespace bl_fiber\node{
class node_address_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
//		$api->smarty->assign($api->exec('bl_nms.node.get', $_POST['node']));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_fiber/node/node_address_form.tpl'));
	}

}}

?>
