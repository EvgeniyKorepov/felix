<?php

namespace bl_nms\snmp_profile{
class snmp_profile_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.SNMP_PROFILE.GET');
		//
		$api->smarty->assign($api->exec('bl_nms.snmp_profile.get', $_POST['snmp_profile']));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('snmp_version'))));
		//
		return array('html' => $api->smarty->fetch('bl_nms/snmp_profile/snmp_profile_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$snmp_profile_id= $_POST['snmp_profile']['id'];
		//
		$snmp_profile_id
			?$api->require_priv('BL_NMS.SNMP_PROFILE.SET')
			:$api->require_priv('BL_NMS.SNMP_PROFILE.NEW');
		//
		$result= $api->exec('bl_nms.snmp_profile.set', $_POST['snmp_profile']);
		if (!$snmp_profile_id) $snmp_profile_id= $result['snmp_profile']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_nms.snmp_profile.get', array('id' => $snmp_profile_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.SNMP_PROFILE.DEL');
		//
		return array('data' => $api->exec('bl_nms.snmp_profile.del', $_POST['snmp_profile']));
	}

}}

?>
