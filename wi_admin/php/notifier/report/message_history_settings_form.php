<?php

namespace notifier\report{
class message_history_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('NOTIFIER.REPORT.MESSAGE_HISTORY');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'message_history', 'param' => 'message_history')));
		//
		return array('html' => $api->smarty->fetch('notifier/report/message_history_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('NOTIFIER.REPORT.MESSAGE_HISTORY');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'message_history', 'data' => $_POST['message_history'])));
	}

}}

?>
