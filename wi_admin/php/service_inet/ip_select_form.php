<?php

namespace service_inet{
class ip_select_form
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', array('id' => $account_id)));
		$address_id= $api->smarty->getTemplateVars('account')['connection']['address']['id'];
		if ($address_id) $api->smarty->assign($api->exec('cat_subnet.subnet.get', array('address_id' => $address_id)));
		//
		return array('html' => $api->smarty->fetch('service_inet/account_params/ip_select_form.tpl'));
	}

	static function API_get_ip($api)
	{
		$subnet_id= $_POST['subnet_id'];
		//
		return array('data' => $api->exec('cat_subnet.registered_ip.get', array('ip' => '0', 'subnet_id' => $subnet_id)));
	}

}}

?>
