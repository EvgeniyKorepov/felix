<?php

namespace cat_connection{
class connection_device_ip_select_form
{
	static function API_get($api)
	{
		$params= array();
		if ($_POST['connection_address_building_id'])
		{
			$api->smarty->assign($api->exec('bl_nms.device.get', $_POST));
		}
		//
		return array('html' => $api->smarty->fetch('cat_connection/connection_device_ip_select_form.tpl'));
	}

}}

?>
