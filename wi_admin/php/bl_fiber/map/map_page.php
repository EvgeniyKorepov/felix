<?php

namespace bl_fiber\map{
class map_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$map_id= $_POST['map']['id'];
		$api->smarty->assign($api->exec('bl_fiber.map.get', array('id' => $map_id)));
		$api->smarty->assign($api->exec('bl_fiber.line_type.get', array('tree' => '1')));
		//
		$data= array(
			'checked_map' => $_POST['checked_map'],
			'errno' => '0'
		);
		//
		return array('html' => $api->smarty->fetch('bl_fiber/map/map_page.tpl'), 'data' => $data);
	}

	static function API_get_data($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$map_id= $_POST['map_id'];
		//
		$map_settings= $api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'map_settings', 'param' => 'map_settings'))['admin_settings']['map_settings'];
		$api->smarty->assign('map_settings', $map_settings);
		$map_source= $map_settings['map_source'];
		//
		if ($map_source) // получаем параметры источника тайлов для карты
			$data['map_source']= $api->exec('bl_fiber.settings.get', array('name' => 'map_source', 'id' => $map_source))['map_source'];
		//
		$get_connection_info= $map_settings['get_connection_info'];
		$get_transition_nodes= 1;
		//
		$data['line']= $api->exec('bl_fiber.line.get', array('map_id' => $map_id))['line'];
		$data['node']= $api->exec('bl_fiber.node.get', array('map_id' => $map_id, 'get_connection_info' => $get_connection_info, 'get_transition_nodes' => $get_transition_nodes))['node'];
		$data['bind']= $api->exec('bl_fiber.bind.get', array('map_id' => $map_id, 'get_transition_nodes' => $get_transition_nodes))['bind'];
		$line_type= $api->exec('bl_fiber.line_type.get')['line_type'];
		$data['line_type']= array();
		foreach ($line_type as $lt) {
			$data['line_type'][$lt['id']]= $lt;
		}
		//
		$data['settings']= $api->exec('bl_fiber.settings.get', array('name' => array('line_color')));
		$data['settings']['map_settings']= $map_settings;
		$data['errno']= 0;
		//
		return array('data' => $data);
	}

}}

?>
