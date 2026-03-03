<?php

namespace bl_admin\admin{
class admin_change_password_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.GET');
		//
		return array('html' => $api->smarty->fetch('bl_admin/admin/admin_change_password_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.SET');
		//
		$password= &$_POST['admin']['password'];
		$password= ($password != '')?sha1($password):'';
		//
		return array('data' => $api->exec('bl_admin.admin.set', $_POST['admin']));
	}

}}

?>
