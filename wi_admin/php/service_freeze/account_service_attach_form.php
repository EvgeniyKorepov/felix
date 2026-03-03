<?php
//
//	управление услугой "Заморозка"
//
namespace service_freeze{
class account_service_attach_form
{
	static function get($api)
	{
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('service_freeze.service_params.get', array('service_id' => $_POST['service_id'])));
		//
		return array('html' => $api->smarty->fetch('service_freeze/account_service/account_service_attach_form.tpl'));
	}

}}
?>
