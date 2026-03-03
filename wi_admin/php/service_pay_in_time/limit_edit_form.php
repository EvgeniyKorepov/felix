<?php

namespace service_pay_in_time{
class limit_edit_form
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_pay_in_time.limit.get', $_POST['rate_limit']));
		//
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class'))));
		//
		return array('html' => $api->smarty->fetch('service_pay_in_time/service_params/limit_edit_form.tpl'));
	}

	static function API_set($api)
	{
		return array('data' => $api->exec('service_pay_in_time.limit.set', $_POST['rate_limit']));
	}

	static function API_del($api)
	{
		return array('data' => $api->exec('service_pay_in_time.limit.del', $_POST['rate_limit']));
	}

}}

?>
