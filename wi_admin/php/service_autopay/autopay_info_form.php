<?php
//
//	информация о подключенных автоплатежах
//
namespace service_autopay{
class autopay_info_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$personal_account_id= $_POST['personal_account_id'];
		//
		$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('id' => $personal_account_id)));
		$api->smarty->assign($api->exec('service_autopay.autopay.get', array('personal_account_id' => $personal_account_id)));
		$api->smarty->assign($api->exec('service_autopay.settings.get', array('name' => array('period', 'status'))));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		$params= $_POST['history'];
		$params['personal_account_id']= $personal_account_id;
		$api->smarty->assign($api->exec('service_autopay.autopay_history.get', $params));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('service_autopay/autopay_info_form.tpl'));

	}
}}
?>
