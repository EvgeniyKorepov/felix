<?php

namespace bl_nms\device{
class snmp
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		return array('data' => $api->exec('bl_nms.device.snmp.get', $_POST['device']));
	}

}}

?>
