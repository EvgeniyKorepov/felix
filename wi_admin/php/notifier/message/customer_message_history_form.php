<?php

namespace notifier\message{
class customer_message_history_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_MESSAGE.GET');
		//
		//	история уведомлений
		//
		$params= array();
		//
		$api->smarty->assign('admin_settings_message_table',$api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'message_table', 'param' => 'message_table'))['admin_settings']['message_table']);
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		$params['limit_rows']= $_POST['limit_rows'];
		//
		if (!isset($params['limit_rows']))
		{
			$params['limit_rows']= $api->smarty->getTemplateVars('admin_settings_message_table')['default_limit_rows'];
			if (!$params['limit_rows']) $params['limit_rows']= 10;
			$api->smarty->assign('message_limit_rows', $params['limit_rows']);
		}
		$params['limit_offset']= $_POST['limit_offset'];
		$params['customer_id']= $_POST['customer_id'];
		$params['get_total']= '1';
		$params['sort']= 'message.id';
		$params['sort_desc']= '1';
		//
		$params['delivery']= $api->smarty->getTemplateVars('admin_settings_message_table')['delivery'];
		//
		$api->smarty->assign($api->exec('notifier.message_history.get', $params));
		$api->smarty->assign('message_total', $api->smarty->getTemplateVars('total'));
		//
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => array('notify_delivery', 'message_type', 'send_status'))));
		$api->smarty->assign($api->exec('notifier.gateway.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('notifier/message/customer_message_history_form.tpl'));
	}
}}

?>
