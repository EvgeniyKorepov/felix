<?php

namespace service_phone\pricelist{
class pricelist_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_PHONE.PRICELIST.GET');
		//
		$api->smarty->assign($api->exec('service_phone.pricelist_group.get', $_POST['pricelist_group']));
		$api->smarty->assign('pricelist_group_', $api->exec('service_phone.pricelist_group.get')['pricelist_group']);
		//
		return array('html' => $api->smarty->fetch('service_phone/pricelist/pricelist_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$pricelist_group_id= $_POST['pricelist_group']['id'];
		//
		$pricelist_group_id
			?$api->require_priv('SERVICE_PHONE.PRICELIST.SET')
			:$api->require_priv('SERVICE_PHONE.PRICELIST.NEW');
		//
		$result= $api->exec('service_phone.pricelist_group.set', $_POST['pricelist_group']);
		if (!$pricelist_group_id) $pricelist_group_id= $result['pricelist_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('service_phone.pricelist_group.get', array('id' => $pricelist_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('SERVICE_PHONE.PRICELIST.DEL');
		//
		return array('data' => $api->exec('service_phone.pricelist_group.del', $_POST['pricelist_group']));
	}


}}

?>
