<?php

namespace cat_ippool{
class ippool_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_IPPOOL.IPPOOL.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('cat_ippool.ippool_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('cat_ippool/ippool_catalog_form.tpl'));
	}
}}

?>
