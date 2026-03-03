<?php

namespace service_phone\zone{
class zone_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_PHONE.ZONE.GET');
		//
		$api->smarty->assign($api->exec('service_phone.zone.get', $_POST['zone']));
		$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'service_type')));
		//
		return array('html' => $api->smarty->fetch('service_phone/zone/zone_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$zone_id= $_POST['zone']['id'];
		//
		$zone_id
			?$api->require_priv('SERVICE_PHONE.ZONE.SET')
			:$api->require_priv('SERVICE_PHONE.ZONE.NEW');
		//
		$result= $api->exec('service_phone.zone.set', $_POST['zone']);
		if (!$zone_id) $zone_id= $result['zone']['id'];
		//
		return array('data' => array_replace($result, $api->exec('service_phone.zone.get', array('id' => $zone_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('SERVICE_PHONE.ZONE.DEL');
		//
		return array('data' => $api->exec('service_phone.zone.del', $_POST['zone']));
	}

}}

?>
