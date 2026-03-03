<?php

namespace cat_address{
class city_edit_page
{

	static function API_get($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign($api->exec('cat_address.city.get', $_POST['city']));
		//
		return ['html' => $api->smarty->fetch('cat_address/city_edit_page.tpl')];
	}

	static function API_set($api)
	{
		$city_id= $_POST['city']['id'];
		$result= $api->exec('cat_address.city.set', $_POST['city']);
		if (!$city_id) $city_id= $result['city']['id'];
		//
		$city_id
			?$api->require_priv('CAT_ADDRESS.ADDRESS.SET')
			:$api->require_priv('CAT_ADDRESS.ADDRESS.NEW');
		//
		return ['data' => array_replace($result, $api->exec('cat_address.city.get', ['id' => $city_id]))];

	}

	static function API_del($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.DEL');
		//
		return ['data' => $api->exec('cat_address.city.del', ['id' => $_POST['city']['id']])];
	}

}}

?>
