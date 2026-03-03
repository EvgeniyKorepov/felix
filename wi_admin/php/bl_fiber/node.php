<?php

namespace bl_fiber{
class node
{
	const NODE_JOIN=        1; // кабельная муфта / узел
	//
	//
	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$node_id= $_POST['node']['id'];
		if (!$node_id) {
			$result= self::API_make_num($api);
			if ($result['data'] && $result['data']['node']) $_POST['node']['num']= $result['data']['node']['num'];
		}
		//
		$data= $api->exec('bl_fiber.node.set', $_POST['node']);
		if ($_POST['node']['num']) $data['node']['num']= $_POST['node']['num'];
		//
		if ($data['errno'] == 0) {
			$node_id= $_POST['node']['id'];
			$line_id= $_POST['node']['line_id'];
			if ($line_id)
			{
				if ($node_id == 0 && $data['node']) $node_id= $data['node']['id'];
				if ($node_id) {
					$api->exec('bl_fiber.bind.set', array('line_id' => $line_id, 'node_id' => $node_id, 'id' => '0'));
				}
			}
		}
		//
		return array('data' => $data);
	}

	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$data= array();
		$data['node']= $api->exec('bl_fiber.node.get', $_POST['node'])['node'];
		$data['errno']= '0';
		//$data['element']= $api->exec('bl_fiber.element.get', $_POST['element'])['element'];
		//
		return array('data' => $data);
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$api->exec('bl_fiber.bind.del', array('node_id' => $_POST['node']['id']));
		$data= $api->exec('bl_fiber.node.del', $_POST['node']);
		//
		return array('data' => $data);
	}

	static function API_make_num($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		if ($_POST['node']) {
			$map_id= $_POST['node']['map_id'];
			if ($map_id) {
				$node_type_id= $_POST['node']['node_type_id'];
				$node_class= (int)($node_type_id / 100);
				if ($node_class == self::NODE_JOIN) { // генерируем номера только для муфт/узлов
					$num_format= '';
					$map= $api->exec('bl_fiber.map.get', array('id' => $map_id, 'get_data' => '1'))['map'];
					if ($map['data']['num_format']) {
						$num_format= $map['data']['num_format'][$node_type_id];
					}
					if ($num_format == '') {
						$node_type= $api->exec('bl_fiber.node_type.get', array('id' => $node_type_id))['node_type'];
						$num_format= $node_type['data']['num_format'];
					}
					if ($num_format != '') {
						return array('data' => $api->exec('bl_fiber.node.make_num',
							array('num_format' => $num_format, 'map_id' => $_POST['node']['map_id'])));
					}
				}
			}
		}
	}
}}

?>
