<?php
//
//	параметры подключения к услуге "SERVICE_NAME" для учетной записи
//
namespace service_megogo{
class account_params
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$account_params_id= $_POST['account_params_id'];
		$account_id= $_POST['account_id'];
		//
		if ($account_params_id)
		{
			$api->smarty->assign($api->exec('service_megogo.account_params.get', array('id' => $account_params_id)));
		}
		$api->smarty->assign('account_id', $account_id);
		//
		return array('html' => $api->smarty->fetch('service_megogo/account_params/account_params.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.SET');
		//
		return array('data' => $api->exec('service_megogo.account_params.set', $_POST['service_megogo']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.DEL');
		//
		return array('data' => $api->exec('service_megogo.account_params.del', $_POST['service_megogo']));
	}

}}
?>
