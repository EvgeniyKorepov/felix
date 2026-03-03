<?php

namespace cat_subnet\report{
class dhcp_leases_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('agent'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'dhcp_leases', 'param' => 'dhcp_leases')));
		//
		return array('html' => $api->smarty->fetch('cat_subnet/report/dhcp_leases_form.tpl'));
	}

	static function API_select($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$result= $api->exec('cat_subnet.dhcp_lease.get', $_POST['dhcp_leases']);
		$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('agent'))));
		//
		$api->smarty->assign($result);
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'dhcp_leases', 'param' => 'dhcp_leases')));
		//
		return array('html' => $api->smarty->fetch('cat_subnet/report/dhcp_leases_result.tpl'));
	}

}}

?>
