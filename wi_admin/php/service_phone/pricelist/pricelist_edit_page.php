<?php

namespace service_phone\pricelist{
class pricelist_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_PHONE.PRICELIST.GET');
		//
		$api->smarty->assign($api->exec('service_phone.pricelist.get', $_POST['pricelist']));
		$api->smarty->assign($api->exec('service_phone.direction.get', array('pricelist_id' => $_POST['pricelist']['id'], 'group' => '1')));
		$api->smarty->assign($api->exec('service_phone.pricelist_group.get'));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'call_direction')));
		//
		return array('html' => $api->smarty->fetch('service_phone/pricelist/pricelist_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$pricelist_id= $_POST['pricelist']['id'];
		//
		$pricelist_id
			?$api->require_priv('SERVICE_PHONE.PRICELIST.SET')
			:$api->require_priv('SERVICE_PHONE.PRICELIST.NEW');
		//
		$result= $api->exec('service_phone.pricelist.set', $_POST['pricelist']);
		if (!$pricelist_id) $pricelist_id= $result['pricelist']['id'];
		//
		return array('data' => array_replace($result, $api->exec('service_phone.pricelist.get', array('id' => $pricelist_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('SERVICE_PHONE.PRICELIST.DEL');
		//
		return array('data' => $api->exec('service_phone.pricelist.del', $_POST['pricelist']));
	}

}}

?>
