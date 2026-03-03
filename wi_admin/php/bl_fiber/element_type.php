<?php

namespace bl_fiber{
class element_type
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$data= $api->exec('bl_fiber.element_type.get', $_POST['element_type']);
		//
		return array('data' => $data);
	}

}}

?>
