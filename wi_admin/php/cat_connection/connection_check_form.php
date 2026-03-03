<?php

namespace cat_connection{
class connection_check_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_CONNECTION.CONNECTION.GET');
		//
		$connection= $api->exec('cat_connection.connection.get', $_POST['connection'])['connection'];
		//
		if ($connection)
		switch ($connection['connection_type'])
		{
			case 40: // GPON
			case 41: // GEPON
			case 42: // Turbo GEPON
				$_POST['connection']= $connection;
				return \pon_manager\onu_info_form::API_get($api);
				break;
			case 10:
			case 11:
			case 20:
				$_POST['connection']= $connection;
				return \bl_nms\device\device_port_form::API_get($api);
				break;
		}
	}
}}

?>
