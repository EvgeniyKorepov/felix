<?php

namespace service_phone\report{
class session_history_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('service_phone.zone.get'));
		$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'session_status')));
		//
		return array('html' => $api->smarty->fetch('service_phone/report/session_history_form.tpl'));
	}

	static function API_select($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$api->smarty->assign($api->exec('service_phone.session.get', $_POST['session_history']));
		$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'session_status')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('service_phone/report/session_history_result.tpl'));
	}

}}

?>
