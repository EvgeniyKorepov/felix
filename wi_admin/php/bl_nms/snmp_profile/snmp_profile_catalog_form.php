<?php

namespace bl_nms\snmp_profile{
class snmp_profile_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.SNMP_PROFILE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.snmp_profile.get'));
		//
		return array('html' => $api->smarty->fetch('bl_nms/snmp_profile/snmp_profile_catalog_form.tpl'));
	}

}}

?>
