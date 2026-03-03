<?php

namespace sorm\registry{
class registry_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('SORM.REGISTRY.GET');
		//
		$system_id= $_POST['registry']['system_id'];
		$registry_id= $_POST['registry']['registry_id'];
		$id= $_POST['registry']['id'];
		//
		if ($id) $api->smarty->assign($api->exec('sorm.registry.get', array('id' => $id, 'registry_id' => $registry_id, 'system_id' => $system_id)));
		$api->smarty->assign('registry_settings',
			$api->exec('sorm.registry.get', array('settings' => '1', 'registry_id' => $registry_id, 'system_id' => $system_id))['registry']);

		$api->smarty->assign('win_id', $api->win_id());
		//
		//
		return array('html' => $api->smarty->fetch('sorm/registry/registry_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$id= $_POST['registry']['id'];
		//
		$id
			?$api->require_priv('SORM.REGISTRY.SET')
			:$api->require_priv('SORM.REGISTRY.NEW');
		//
		return array('data' => $api->exec('sorm.registry.set', $_POST['registry']));
	}

	static function API_del($api)
	{
		$api->require_priv('SORM.REGISTRY.DEL');
		//
		return array('data' => $api->exec('sorm.registry.del', $_POST['registry']));
	}
}}

?>
