<?php

namespace notifier\message{
class message_table_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_MESSAGE.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'message_table', 'param' => 'message_table')));
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => array('notify_delivery'))));
		//
		return array('html' => $api->smarty->fetch('notifier/message/message_table_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_MESSAGE.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'message_table', 'data' => $_POST['message_table'])));
	}

}}

?>
