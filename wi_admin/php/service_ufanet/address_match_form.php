<?php

namespace service_ufanet{
class address_match_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_UFANET.ADDRESS_MATCH.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign($api->exec('service_ufanet.ufanet_config.get'));
		//
		return array('html' => $api->smarty->fetch('service_ufanet/address_match/address_match_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('CAT_UFANET.ADDRESS_MATCH.GET');
		//
		$api->smarty->assign($api->exec('service_ufanet.address_match.get', $_POST['address_match']));
		$api->smarty->assign('limit_rows_', $_POST['address_match']['limit_rows']);
		$api->smarty->assign('limit_offset_', $_POST['address_match']['limit_offset']);
		$api->smarty->assign($api->exec('service_ufanet.ufanet_config.get'));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'address_match_select', 'param' => 'address_match_select')));
		//
		return array('html' => $api->smarty->fetch('service_ufanet/address_match/address_match_result.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('CAT_UFANET.ADDRESS_MATCH.SET');
		//
		return ['data' => $api->exec('service_ufanet.address_match.set', $_POST['address_match']) ];
	}

}}

?>
