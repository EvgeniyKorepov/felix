<?php

namespace bl_admin\hello{
class hello_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.CUSTOMER.NEW');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_admin/hello/hello_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'hello', 'data' => $_POST['hello'])));
	}


}}

?>
