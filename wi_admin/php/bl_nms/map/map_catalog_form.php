<?php

namespace bl_nms\map{
class map_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.map_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_nms/map/map_catalog_form.tpl'));
	}

}}

?>
