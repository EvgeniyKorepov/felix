<?php

namespace bl_fiber{
class line
{
	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$data= $api->exec('bl_fiber.line.set', $_POST['line']);
		$line_id= $_POST['line']['id'];
		$node_id= $_POST['line']['node_id'];
		if ($node_id)
		{
			if ($line_id == 0 && $data['line']) $line_id= $data['line']['id'];
			if ($line_id) {
				$api->exec('bl_fiber.bind.set', array('line_id' => $line_id, 'node_id' => $node_id, 'id' => '0'));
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
		$data['line']= $api->exec('bl_fiber.line.get', $_POST['line'])['line'];
		$data['errno']= '0';
		//
		return array('data' => $data);
	}

	static function API_split($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$node_id= $_POST['line']['node_id'];
		$data= $api->exec('bl_fiber.line.split', $_POST['line']);
		if ($data['errno'] == '0' && $node_id)
		{
			$line_id= array();
			foreach ($data['line'] as $line) array_push($line_id, $line['id']);
			$api->exec('bl_fiber.bind.set', array('line_id' => $line_id, 'node_id' => $node_id, 'id' => '0'));
		}
		//
		return array('data' => $data);
	}

	static function API_merge($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$data= $api->exec('bl_fiber.line.merge', $_POST['line']);
		//
		return array('data' => $data);
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$api->exec('bl_fiber.bind.del', array('line_id' => $_POST['line']['id']));
		$data= $api->exec('bl_fiber.line.del', $_POST['line']);
		//
		return array('data' => $data);
	}

}}

?>
