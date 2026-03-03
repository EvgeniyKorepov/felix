<?php

namespace bl_billing\account{
class account_service_history_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_SERVICE.HISTORY');
		//
		// получаем историю подключений/отключений услуг для данной учетной записи
		$api->smarty->assign($api->exec('bl_billing.account_service_history.get', $_POST['history']));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_service_operation'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_service_history_form.tpl'));
	}
}}

?>
