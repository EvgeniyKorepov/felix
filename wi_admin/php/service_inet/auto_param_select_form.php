<?php

namespace service_inet{
class auto_param_select_form
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		// выбираем гостевые сессии
		$api->smarty->assign($api->exec('service_inet.session.get', array('session_type' => '3')));
		// выбираем гостевые DHCP лизы
		$api->smarty->assign($api->exec('cat_subnet.dhcp_lease.get', array('guest' => '1')));
		//
		$scheme_id= $_POST['scheme_id'];
		if ($scheme_id) {
			$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => 'service_inet_scheme', 'id' => $scheme_id)));
		}
		//
		return array('html' => $api->smarty->fetch('service_inet/account_params/auto_param_select_form.tpl'));
	}

	static function API_get_from_guest($api)
	{
		//
		return array('data' => $api->exec('service_inet.account_params.get_from_guest', $_POST['params']));
	}

}}

?>
