<?php

namespace bl_admin\admin{
class admin_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', $_POST['admin_group']));
		$api->smarty->assign('admin_group_', $api->exec('bl_admin.admin_group.get')['admin_group']);
		//
		return array('html' => $api->smarty->fetch('bl_admin/admin/admin_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$admin_group_id= $_POST['admin_group']['id'];
		//
		$admin_group_id
			?$api->require_priv('BL_ADMIN.ADMIN.SET')
			:$api->require_priv('BL_ADMIN.ADMIN.NEW');
		//
		$result= $api->exec('bl_admin.admin_group.set', $_POST['admin_group']);
		if (!$admin_group_id) $admin_group_id= $result['admin_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_admin.admin_group.get', array('id' => $admin_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.DEL');
		//
		return array('data' => $api->exec('bl_admin.admin_group.del', $_POST['admin_group']));
	}


}}

?>
