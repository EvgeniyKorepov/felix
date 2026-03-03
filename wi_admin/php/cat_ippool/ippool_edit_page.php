<?php

namespace cat_ippool{
class ippool_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('CAT_IPPOOL.IPPOOL.GET');
		//
		$ippool_id= $_POST['ippool']['id'];
		//
		$api->smarty->assign('ippool_group', array());
		$api->smarty->assign('ippool', array());
		$api->smarty->assign($api->exec('cat_ippool.ippool_group.get', array('tree' => '1')));
		$api->smarty->assign('ippool_group_', $api->smarty->getTemplateVars('ippool_group'));
		$api->smarty->assign('ippool_', $api->smarty->getTemplateVars('ippool'));
		//
		$api->smarty->assign($api->exec('cat_ippool.ippool_group.get'));
		$api->smarty->assign($api->exec('cat_ippool.ippool.get', array('id' => $ippool_id)));
		//
		return array('html' => $api->smarty->fetch('cat_ippool/ippool_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$ippool_id= $_POST['ippool']['id'];
		//
		$ippool_id
			?$api->require_priv('CAT_IPPOOL.IPPOOL.SET')
			:$api->require_priv('CAT_IPPOOL.IPPOOL.NEW');
		//
		$result= $api->exec('cat_ippool.ippool.set', $_POST['ippool']);
		if (!$ippool_id) $ippool_id= $result['ippool']['id'];
		//
		return array('data' => array_replace($result, $api->exec('cat_ippool.ippool.get', array('id' => $ippool_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_IPPOOL.IPPOOL.DEL');
		//
		return array('data' => $api->exec('cat_ippool.ippool.del', $_POST['ippool']));
	}


}}

?>
