<?php

namespace pon_manager{
class config_tmpl_page
{
	static function API_get($api)
	{
		$api->require_priv('PON_MANAGER.CONFIG_TMPL.GET');
		//
		$api->smarty->assign($api->exec('pon_manager.config_tmpl.get', $_POST['config_tmpl']));
		//
		return array('html' => $api->smarty->fetch('pon_manager/config_tmpl_page.tpl'));
	}

	static function API_set($api)
	{
		$config_tmpl_id= $_POST['config_tmpl']['id'];
		//
		$config_tmpl_id
			?$api->require_priv('PON_MANAGER.CONFIG_TMPL.SET')
			:$api->require_priv('PON_MANAGER.CONFIG_TMPL.NEW');
		//
		$result= $api->exec('pon_manager.config_tmpl.set', $_POST['config_tmpl']);
		if (!$config_tmpl_id) $config_tmpl_id= $result['config_tmpl']['id'];
		//
		return array('data' => array_replace($result, $api->exec('pon_manager.config_tmpl.get', array('id' => $config_tmpl_id))));

	}

	static function API_del($api)
	{
		$api->require_priv('PON_MANAGER.CONFIG_TMPL.DEL');
		//
		return array('data' => $api->exec('pon_manager.config_tmpl.del', $_POST['config_tmpl']));
	}


}}

?>
