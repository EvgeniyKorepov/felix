<?php

namespace notifier\report{
class message_history_form
{
	static function API_get($api)
	{
		$api->require_priv('NOTIFIER.REPORT.MESSAGE_HISTORY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		$api->smarty->assign($api->exec('bl_admin.admin.get'));
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => array('notify_delivery', 'message_type', 'send_status'))));
		$api->smarty->assign($api->exec('notifier.gateway.get'));
		//
		$api->smarty->assign('admin_settings',$api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'message_history', 'param' => 'message_history'))['admin_settings']['message_history']);
		//
		return array('html' => $api->smarty->fetch('notifier/report/message_history_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('NOTIFIER.REPORT.MESSAGE_HISTORY');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => array('notify_delivery', 'message_type', 'send_status'))));
		$api->smarty->assign($api->exec('notifier.gateway.get'));
		//
		$api->smarty->assign('admin_settings',$api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'message_history', 'param' => 'message_history'))['admin_settings']['message_history']);
		//
		$api->smarty->assign($api->exec('notifier.message_history.get', $_POST['message_history']));
		//
		return array('html' => $api->smarty->fetch('notifier/report/message_history_result.tpl'));
	}


}}

?>
