<?php
//
//	управление услугой "Wink"
//
namespace service_wink{
class account_service_attach_form
{
	static function get($api)
	{
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('service_wink.account_params.get', array('account_id' => $account_id)));
		$api->smarty->assign($api->exec('service_wink.settings.get', array('name' => 'phone_format')));
		//
		return array('html' => $api->smarty->fetch('service_wink/account_service/account_service_attach_form.tpl'));
	}

}}
?>
