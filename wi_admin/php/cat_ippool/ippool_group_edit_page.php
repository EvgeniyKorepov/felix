<?php

namespace cat_ippool{
class ippool_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('CAT_IPPOOL.IPPOOL.GET');
		//
		$api->smarty->assign($api->exec('cat_ippool.ippool_group.get', $_POST['ippool_group']));
		$api->smarty->assign('ippool_group_', $api->exec('cat_ippool.ippool_group.get')['ippool_group']);
		//
		return array('html' => $api->smarty->fetch('cat_ippool/ippool_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$ippool_group_id= $_POST['ippool_group']['id'];
		//
		$ippool_group_id
			?$api->require_priv('CAT_IPPOOL.IPPOOL.SET')
			:$api->require_priv('CAT_IPPOOL.IPPOOL.NEW');
		//
		$result= $api->exec('cat_ippool.ippool_group.set', $_POST['ippool_group']);
		if (!$ippool_group_id) $ippool_group_id= $result['ippool_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('cat_ippool.ippool_group.get', array('id' => $ippool_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_IPPOOL.IPPOOL.DEL');
		//
		return array('data' => $api->exec('cat_ippool.ippool_group.del', $_POST['ippool_group']));
	}


}}

?>
