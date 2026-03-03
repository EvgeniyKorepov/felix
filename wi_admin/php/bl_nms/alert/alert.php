<?php

namespace bl_nms\alert{
class alert
{
	static function get($api)
	{
		$connection= $_POST['connection'];
		if ($connection)
		{// получаем ip оборудования из параметров подключения абонента
			$device_ip= $connection['data']['sw_ip'];
			if ($device_ip) // получаем список текущих аварий
				return $api->exec('bl_nms.alert.get', array('device_ip' => $device_ip, 'date_close' => '0'))['alert'];
		}
		return array();
	}
}}

?>
