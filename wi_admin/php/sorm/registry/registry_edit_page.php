<?php

namespace sorm\registry{
class registry_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('SORM.REGISTRY.GET');
		//
		$system_id= $_POST['registry']['system_id'];
		$registry_id= $_POST['registry']['registry_id'];
		//
		$api->smarty->assign('system_id', $system_id);
		$api->smarty->assign('registry_id', $registry_id);
		//
		$api->smarty->assign($api->exec('sorm.registry.get', array('system_id' => $system_id, 'registry_id' => $registry_id)));
		$api->smarty->assign('registry_settings', $api->exec('sorm.registry.get', array('settings' => '1', 'system_id' => $system_id, 'registry_id' => $registry_id))['registry']);
		//
		return array('html' => $api->smarty->fetch('sorm/registry/registry_edit_page.tpl'));
	}

}}

?>
