<?php

namespace cat_address{
class building_edit_page
{

	static function API_get($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign($api->exec('cat_address.building.get', $_POST['building']));
		$api->smarty->assign($api->exec('cat_address.street.get', ['city_id' => $_POST['building']['city_id']]));
		$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'building_extra_fields')));
		$building_id= $_POST['building']['id'];
		if ($building_id)
		{// загружаем точки монтажа оборудования
			$api->smarty->assign($api->exec('cat_address.address.get', array('building_id' => $building_id, 'mountpoint' => '1')));
			$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'address_type')));
		}
		//
		return ['html' => $api->smarty->fetch('cat_address/building_edit_page.tpl')];
	}


	static function API_set($api)
	{
		$building_id= $_POST['building']['id'];
		$_POST['building']['rebuild_name']= '1';
		//
		$building_id
			?$api->require_priv('CAT_ADDRESS.ADDRESS.SET')
			:$api->require_priv('CAT_ADDRESS.ADDRESS.NEW');
		//
		$result= $api->exec('cat_address.building.set', $_POST['building']);
		if (!$building_id) $building_id= $result['building']['id'];
		//
		return ['data' => array_replace($result, $api->exec('cat_address.building.get', ['id' => $building_id]))];
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_ADDRESS.ADDRESS.DEL');
		//
		return ['data' => $api->exec('cat_address.building.del', $_POST['building'])];
	}
}}

?>
