<?php

namespace service_inet\report{
class summary_traffic_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.CUSTOMER_DYNAMICS');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class'))));
		//
		return array('html' => $api->smarty->fetch('service_inet/report/summary_traffic_form.tpl'));
	}

	static function API_select($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.CUSTOMER_DYNAMICS');
		//
		$api->smarty->assign($api->exec('service_inet.report.summary_traffic.get', $_POST['report']));
		//
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('service_inet_traffic_class'))));
		//
		return array('html' => $api->smarty->fetch('service_inet/report/summary_traffic_result.tpl'));
	}

}}

?>
