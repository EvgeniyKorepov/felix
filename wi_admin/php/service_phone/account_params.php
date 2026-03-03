<?php
//
//	параметры подключения к услуге "Телефон" для учетной записи
//
namespace service_phone{
class account_params
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$account_params_id= $_POST['account_params_id'] + 0;
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('service_phone.account_params.get', array('id' => $account_params_id)));
		if (!$account_params_id) $api->smarty->append('account_params', array('account_id' => $account_id), true);
		$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'service_phone_scheme')));
		$api->smarty->assign('account_id', $account_id);
		//
		return array('html' => $api->smarty->fetch('service_phone/account_params/account_params.tpl'));
	}

	static function API_get_defaults($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		return array('data' => $api->exec('service_phone.account_params.get_defaults', array('account_id' => $_POST['account_id'], 'scheme_id' => $_POST['scheme_id'])));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.SET');
		//
		return array('data' => $api->exec('service_phone.account_params.set', $_POST['service_phone']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.DEL');
		//
		return array('data' => $api->exec('service_phone.account_params.del', $_POST['service_phone']));
	}

}}
?>
