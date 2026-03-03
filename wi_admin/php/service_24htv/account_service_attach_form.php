<?php
//
//	управление услугой "24часаТВ"
//
namespace service_24htv{
class account_service_attach_form
{
	static function get($api)
	{
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('service_24htv.account_params.get', array('account_id' => $account_id)));
		$api->smarty->assign($api->exec('service_24htv.settings.get', array('name' => 'phone_format')));
		//
		return array('html' => $api->smarty->fetch('service_24htv/account_service/account_service_attach_form.tpl'));
	}

}}
?>
