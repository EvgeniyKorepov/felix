<?php

namespace service_inet{
class limit_edit_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_inet.limit.get', $_POST['service_inet_limit']));
		$api->smarty->assign($api->exec('bl_billing.service.get', array('id' => $_POST['service_inet_limit']['service_id'])));
		//
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array(
			'service_inet_limit_type', 'service_inet_traffic_class', 'service_inet_overlimit_action', 'service_inet_traffic_join'))));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('service_inet/service_params/limit_edit_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('service_inet.limit.set', $_POST['service_inet_limit']));
	}

	static function API_del($api)
	{
		return array('data' => $api->exec('service_inet.limit.del', $_POST['service_inet_limit']));
	}

}}

?>
