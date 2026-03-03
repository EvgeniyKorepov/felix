<?php

namespace bl_fiber\element{
class element_ip_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		if ($_POST['device'] && $_POST['device']['address_id'])
		{
			$api->smarty->assign($api->exec('bl_nms.device.get', $_POST['device']));
			$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_state'))));
		}
		//
		return array('html' => $api->smarty->fetch('bl_fiber/element/element_ip_select_form.tpl'));
	}

}}

?>
