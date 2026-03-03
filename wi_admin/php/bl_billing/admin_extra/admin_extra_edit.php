<?php

namespace bl_billing\admin_extra{
class admin_extra_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$admin_id= $_POST['admin_id'];
		if ($admin_id) $api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'admin_extra', 'id' => $admin_id)));
		$api->smarty->assign($api->exec('bl_billing.customer_group.get', array('extra_group' => '0')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/admin_extra/admin_extra_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		//
		$admin_id= $_POST['admin_id'];
		if ($admin_id)
			return array('data' => $api->exec('bl_billing.settings.set', array('name' => 'admin_extra', 'id' => $admin_id, 'data' => $_POST['admin_extra'])));
	}

}}

?>
