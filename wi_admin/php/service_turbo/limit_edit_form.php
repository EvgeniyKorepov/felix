<?php

namespace service_turbo{
class limit_edit_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_turbo.limit.get', $_POST['service_turbo_limit']));
		//
		$api->smarty->assign($api->exec('service_turbo.settings.get', array('name' => array('on_condition', 'off_condition'))));
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class', 'service_inet_traffic_join'))));
		$api->smarty->assign($api->exec('bl_billing.pricelist.get'));
		//
		return array('html' => $api->smarty->fetch('service_turbo/service_params/limit_edit_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('service_turbo.limit.set', $_POST['service_turbo_limit']));
	}

	static function API_del($api)
	{
		return array('data' => $api->exec('service_turbo.limit.del', $_POST['service_turbo_limit']));
	}

}}

?>
