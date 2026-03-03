<?php
//
//	управление услугой "Внешний IP-адрес"
//
namespace service_real_ip{
class account_service_attach_form
{
	static function get($api)
	{
		$account_id= $_POST['account_id'];
		// получаем список подключенных внешних ip адресов
		$api->smarty->assign($api->exec('service_real_ip.usage.get',
			array(
				'account_id' => $account_id
			)));
		// получаем список локальных ip адресов
		$api->smarty->assign($api->exec('service_inet.account_params.get',
			array(
				'account_id' => $account_id
			)));
		//
		return array('html' => $api->smarty->fetch('service_real_ip/account_service/account_service_attach_form.tpl'));
	}

}}
?>
