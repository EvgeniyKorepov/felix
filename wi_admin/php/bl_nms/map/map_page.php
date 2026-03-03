<?php

namespace bl_nms\map{
class map_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.map.get', $_POST['map']));
		//
		return array('html' => $api->smarty->fetch('bl_nms/map/map_page.tpl'));
	}

	static function API_get_data($api)
	{
		$api->require_priv('BL_NMS.MAP.GET');
		//
		$map_id= $_POST['map_id'];
		//
		$data['device']= $api->exec('bl_nms.device.get', array('map_id' => $map_id, 'result' => ['device', 'device.address']))['device'];
		$data['link']= $api->exec('bl_nms.link.get', array('map_id' => $map_id, 'get_link_data' => '1', 'result' => ['link']))['link'];
		$data['errno']= 0;
		//
		return array('data' => $data);
	}

}}

?>
