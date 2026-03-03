<?php

namespace bl_admin\admin{
class admin_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1', 'hidden' => '2')));
		//
		return array('html' => $api->smarty->fetch('bl_admin/admin/admin_catalog_form.tpl'));
	}
}}

?>
