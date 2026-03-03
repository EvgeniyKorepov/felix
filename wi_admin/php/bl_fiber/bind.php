<?php

namespace bl_fiber{
class bind
{
	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$data= $api->exec('bl_fiber.bind.set', $_POST['bind']);
		//
		return array('data' => $data);
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		return array('data' => $api->exec('bl_fiber.bind.del', array('id' => $_POST['bind']['id'])));
	}

}}

?>
