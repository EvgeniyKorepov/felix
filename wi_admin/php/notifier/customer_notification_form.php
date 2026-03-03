<?php

namespace notifier{
class customer_notification_form
{
	static function API_get($api)
	{
		$api->require_any_priv(array(
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE',
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_SELECTED',
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_ALL'));
		//
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => 'notify_delivery')));
		$api->smarty->assign($api->exec('notifier.gateway.get'));
		//
		$api->smarty->assign($api->get_priv(array(
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE',
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_SELECTED',
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_ALL')));
		//

		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		if ($module['bl_billing'])
			$api->smarty->assign($api->exec('bl_billing.service_group.get', array('tree' => '1'))); // дерево услуг
		//
		return array('html' => $api->smarty->fetch('notifier/notification/customer_notification_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_any_priv(array(
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE',
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_SELECTED',
			'BL_BILLING.CUSTOMER_MESSAGE.SEND_ALL'));
		//
		return array('data' => $api->exec('notifier.message.multicast', $_POST['notification']));
	}

}}

?>
