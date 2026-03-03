<?php

namespace cat_address{
class address_search_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		return array('html' => $api->smarty->fetch('cat_address/address_search_form.tpl'));
	}

	static function API_search($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign($api->exec('cat_address.building.search', array('search_string' => $_POST['search_string'])));
		//
		return array('html' => $api->smarty->fetch('cat_address/address_search_result.tpl'));
	}

}}

?>
