<?php
//
//	управление услугой "Softline"
//
namespace service_softline{
class account_service_attach_form
{
	static function get($api)
	{
		$api->smarty->assign($api->exec('service_softline.settings.get', array('name' => 'phone_format')));
		$service_params= $api->exec('service_softline.service_params.get', array('service_id' => $_POST['service_id']))['service_params'];
		$api->smarty->assign('service_params', $service_params);
		$product_code= $service_params['product_code'];
		//$api->smarty->assign($api->exec('service_softline.account_params.get', array('account_id' => $_POST['account_id'], 'product_code' => $product_code)));
		//
		return array('html' => $api->smarty->fetch('service_softline/account_service/account_service_attach_form.tpl'));
	}

}}
?>
