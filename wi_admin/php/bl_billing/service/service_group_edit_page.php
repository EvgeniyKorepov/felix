<?php

namespace bl_billing\service{
class service_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.service_group.get', $_POST['service_group']));
		$api->smarty->assign('service_group_', $api->exec('bl_billing.service_group.get')['service_group']);
		//
		return array('html' => $api->smarty->fetch('bl_billing/service/service_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$service_group_id= $_POST['service_group']['id'];
		//
		$service_group_id
			?$api->require_priv('BL_BILLING.SERVICE.SET')
			:$api->require_priv('BL_BILLING.SERVICE.NEW');
		//
		$result= $api->exec('bl_billing.service_group.set', $_POST['service_group']);
		if (!$service_group_id) $service_group_id= $result['service_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.service_group.get', array('id' => $service_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.DEL');
		//
		return array('data' => $api->exec('bl_billing.service_group.del', $_POST['service_group']));
	}


}}

?>
