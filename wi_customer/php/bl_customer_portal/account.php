<?php

namespace bl_customer_portal{
class account
{

	static function API_info($api)
	{
		// получаем параметры учетной записи для подключения к услугам

		// получаем список типов услуг у которых поддерживается конфигурирование параметров подключения к услуге
		$service_class= $api->exec('bl_billing.service_class.get', array('loaded' => '1', 'options' => '1'))['service_class'];
		foreach ($service_class as &$sc)
		{// получаем информацию о параметрах подключения к услугам для данной учетной записи
			$sc['account_params']= $api->exec($sc['module_name'].'.account_params.get',
				array('account_id' => $api->session->account['id']))['account_params'];
		}
		$api->smarty->assign('service_class', $service_class);
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type', 'account_block_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/account_info.tpl'));
	}


	static function API_select($api)
	{
		$method= $_POST['method'];
		//
		if ($method == 'do_select')
		{
			$api->session->account['id']= $_POST['account_id'];
			//
			$api->session->reload(); // перезагружаем данные сессии
			//
			return array('action_id' => '.');
		}
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', array(
			'customer_id' => $api->session->customer_id,
			'exclude_disconnected' => 1,
			'result' => array('account', 'account.account_tariff', 'account.account_tariff.tariff')
		)));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type', 'account_block_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/account_select.tpl'));
	}

	static function API_activate($api)
	{
		$method= $_POST['method'];
		//
		$api->exec('bl_billing.account.set', array('id' => $api->session->account['id'], 'block' => '0')); // активируем учетную запись (снимаем блокировку)
		//
		$api->session->reload(); // перезагружаем данные сессии
		//
		return array('action_id' => '.');
	}
}}

?>
