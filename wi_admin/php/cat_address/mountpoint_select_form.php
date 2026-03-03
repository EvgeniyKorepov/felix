<?php

namespace cat_address{
class mountpoint_select_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'address_type')));
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('cat_address/mountpoint_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.SET');
		//
		$mountpoint_select= $_POST['mountpoint_select'];
		$mountpoint_select['mountpoint']= '1';
		//
		$api->smarty->assign($api->exec('cat_address.address.get', $mountpoint_select));
		$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'address_type')));
		//
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		return array('html' => $api->smarty->fetch('cat_address/mountpoint_select_result.tpl'));
	}

}}

?>
