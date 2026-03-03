<?php

namespace call_center\admin_extra{
class admin_extra_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$admin_id= $_POST['admin_id'];
		if ($admin_id) $api->smarty->assign($api->exec('call_center.settings.get', array('name' => 'admin_extra', 'id' => $admin_id)));
		//
		return array('html' => $api->smarty->fetch('call_center/admin_extra/admin_extra_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		//
		$admin_id= $_POST['admin_id'];
		if ($admin_id)
			return array('data' => $api->exec('call_center.settings.set', array('name' => 'admin_extra', 'id' => $admin_id, 'data' => $_POST['admin_extra'])));
	}

}}

?>
