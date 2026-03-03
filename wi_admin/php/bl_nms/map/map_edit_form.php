<?php

namespace bl_nms\map{
class map_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.map.get', $_POST['map']));
		$api->smarty->assign($api->exec('bl_nms.map_group.get'));
		//
		return array('html' => $api->smarty->fetch('bl_nms/map/map_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$map_id= $_POST['map']['id'];
		//
		$map_id
			?$api->require_priv('BL_NMS.MAP.SET')
			:$api->require_priv('BL_NMS.MAP.NEW');
		//
		$result= $api->exec('bl_nms.map.set', $_POST['map']);
		if (!$map_id) $map_id= $result['map']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_nms.map.get', array('id' => $map_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.MAP.DEL');
		//
		return array('data' => $api->exec('bl_nms.map.del', $_POST['map']));
	}

}}

?>
