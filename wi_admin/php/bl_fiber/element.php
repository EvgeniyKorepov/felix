<?php

namespace bl_fiber{
class element
{
	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$data= $api->exec('bl_fiber.element.set', $_POST['element']);
		//
		return array('data' => $data);
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$data= $api->exec('bl_fiber.element.del', $_POST['element']);
		//
		return array('data' => $data);
	}

}}

?>
