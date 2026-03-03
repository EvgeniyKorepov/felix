<?php

namespace bl_admin{
class validator
{
	//
	static function API_get($api)
	{
		return array('data' => $api->exec('bl_admin.settings.get', array('name' => 'validator')));
	}
}}

?>
