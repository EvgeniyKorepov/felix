<?php

namespace bl_customer_portal{
class support
{
	static function API_info($api)
	{
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		//
		$menu_id= '.support.post';
		$api->smarty->assign('menu_settings', $api->exec('bl_customer_portal.settings.get',
			array(
				'name' => $profile_type,
				'id' => $api->session->profile_id,
				'param' => $menu_id)
			)[$profile_type][$menu_id]);
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/support.tpl'));
	}

	static function API_faq($api)
	{
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		//
		$menu_id= '.support.faq';
		$api->smarty->assign('menu_settings', $api->exec('bl_customer_portal.settings.get',
			array(
				'name' => $profile_type,
				'id' => $api->session->profile_id,
				'param' => $menu_id)
			)[$profile_type][$menu_id]);
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/support.tpl'));
	}

	static function API_call($api)
	{
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		//
		$menu_id= '.support.call';
		$api->smarty->assign('menu_settings', $api->exec('bl_customer_portal.settings.get',
			array(
				'name' => $profile_type,
				'id' => $api->session->profile_id,
				'param' => $menu_id)
			)[$profile_type][$menu_id]);
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/support.tpl'));
	}

	static function API_settings($api)
	{
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/settings.tpl'));
	}

}}

?>
