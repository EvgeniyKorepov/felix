<?php

namespace cat_address{
class street_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign($api->exec('cat_address.street.get', $_POST['street']));
		$api->smarty->assign($api->exec('cat_address.city.get'));
		return ['html' => $api->smarty->fetch('cat_address/street_edit_page.tpl')];
	}

	static function API_set($api)
	{
		$street_id= $_POST['street']['id'];
		$result= $api->exec('cat_address.street.set', $_POST['street']);
		if (!$street_id) $street_id= $result['street']['id'];
		//
		$street_id
			?$api->require_priv('CAT_ADDRESS.ADDRESS.SET')
			:$api->require_priv('CAT_ADDRESS.ADDRESS.NEW');
		//
		return ['data' => array_replace($result, $api->exec('cat_address.street.get', ['id' => $street_id]))];
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.DEL');
		//
		return ['data' => $api->exec('cat_address.street.del', $_POST['street'])];
	}

}}

?>
