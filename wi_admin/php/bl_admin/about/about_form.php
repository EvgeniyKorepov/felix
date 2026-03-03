<?php

namespace bl_admin\about{
class about_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.CUSTOMER.NEW');
		//
		$api->smarty->assign($api->exec('bl_admin.product_info.get'));
		$api->smarty->assign($api->exec('bl_admin.hardware_info.get'));
		$api->smarty->assign($api->exec('bl_admin.os_info.get'));
		$api->smarty->assign($api->exec('bl_admin.license.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_admin/about/about_form.tpl'));
	}


}}

?>
