<?php

namespace cat_address{
class mountpoint_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$_POST['address']['mountpoint']= '1';
		$api->smarty->assign($api->exec('cat_address.address.get', $_POST['address']));
		$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'address_type')));
		//
		return array('html' => $api->smarty->fetch('cat_address/mountpoint_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.SET');
		//
		$_POST['address']['mountpoint']= '1';
		$address_id= $_POST['address']['id'];
		//
		$result= $api->exec('cat_address.address.set', $_POST['address']);
		if (!$address_id) $address_id= $result['address']['id'];
		//
		return ['data' => array_replace($result, $api->exec('cat_address.address.get', ['id' => $address_id]))];
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.SET');
		//
		$_POST['address']['mountpoint']= '1';
		return array('data' => $api->exec('cat_address.address.del', $_POST['address']));
	}

	static function API_make_number($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		return array('data' => $api->exec('cat_address.address.make_number', array('number_format' => $_POST['number_format'])));
	}

}}

?>
