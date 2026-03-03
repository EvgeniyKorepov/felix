<?php
//
//	параметры подключения к услуге "Антивирус Dr.Web" для учетной записи
//
namespace service_drweb{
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
			$api->smarty->assign($api->exec('service_drweb.account_params.get', array('id' => $account_params_id)));
		}
		$api->smarty->assign('account_id', $account_id);
		//
		return array('html' => $api->smarty->fetch('service_drweb/account_params/account_params.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.SET');
		//
		$account_params= array();
		//
		foreach($_POST as $name => $value)
		{
			if (preg_match('/^service_drweb_(\S*)/', $name, $res))
			{
				$account_params[$res[1]]= $value;
			}
		}
		//
		return array('data' => $api->exec('service_drweb.account_params.set', $account_params));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.DEL');
		//
		$account_params_id= $_POST['service_drweb_id'];
		if ($account_params_id)
		{
			return array('data' => $api->exec('service_drweb.account_params.del', array('id' => $account_params_id)));
		}
	}

}}
?>
