<?php

namespace notifier\message{
class message_data_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_MESSAGE.GET');
		//
		$message_id= $_POST['message_id'];
		//
		$api->smarty->assign($api->exec('notifier.message_history.get', array('id' => $message_id)));
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => array('notify_delivery', 'message_type', 'send_status', 'message_data'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('notifier/message/message_data_form.tpl'));
	}


}}

?>
