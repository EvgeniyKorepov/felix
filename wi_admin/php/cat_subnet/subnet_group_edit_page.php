<?php

namespace cat_subnet{
class subnet_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.GET');
		//
		$api->smarty->assign($api->exec('cat_subnet.subnet_group.get', $_POST['subnet_group']));
		$api->smarty->assign('subnet_group_', $api->exec('cat_subnet.subnet_group.get')['subnet_group']);
		//
		return array('html' => $api->smarty->fetch('cat_subnet/subnet_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$subnet_group_id= $_POST['subnet_group']['id'];
		//
		$subnet_group_id
			?$api->require_priv('CAT_SUBNET.SUBNET.SET')
			:$api->require_priv('CAT_SUBNET.SUBNET.NEW');
		//
		$result= $api->exec('cat_subnet.subnet_group.set', $_POST['subnet_group']);
		if (!$subnet_group_id) $subnet_group_id= $result['subnet_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('cat_subnet.subnet_group.get', array('id' => $subnet_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.DEL');
		//
		return array('data' => $api->exec('cat_subnet.subnet_group.del', $_POST['subnet_group']));
	}


}}

?>
