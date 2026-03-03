<?php

namespace bl_admin\license{
class license_hdid_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.LICENSE.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.license.hdid.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_admin/license/license_hdid_form.tpl'));
	}


}}

?>
