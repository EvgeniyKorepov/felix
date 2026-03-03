<?php

namespace bl_billing\customer{
class customer_search_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		// получаем список загруженных модулей
		$api->smarty->assign($api->exec('module.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_search_form.tpl'));
	}

	static function API_search($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		if ($module['service_inet'] && $_POST['customer_search']['service_inet_param_mac'] != '')
		{
			$mac= $_POST['customer_search']['service_inet_param_mac'];
			// приводим к стандартному виду
			$mac= strtolower(preg_replace('/-/', ':', $mac));
			//
			$account_params= $api->exec('service_inet.account_params.get', array('param_name' => 'mac', 'param_value' => $mac))['account_params'];
			$account_id= array(-1);
			foreach ($account_params as $ap)
			{
				array_push($account_id, $ap['account_id']);
			}
			$_POST['customer_search']['account_id']= $account_id;
		}
		//
		if ($_POST['customer_search']['account_id'] && $_POST['customer_search']['account_id'][0] == '') {
			unset($_POST['customer_search']['account_id']);
		}
		//
		$_POST['customer_search']['limit_offset']= 0;
		$_POST['customer_search']['limit_rows']= 50;
		$api->smarty->assign('limit_rows', $_POST['customer_search']['limit_rows']);
		$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['customer_search']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_type', 'customer_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_search_result.tpl'));
	}

}}

?>
