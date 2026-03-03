<?php

namespace notifier{
class settings_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		$api->smarty->assign($api->exec('notifier.settings.get', array('name' => 'notify_delivery')));
		//
		$data= $api->exec('notifier.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		if ($_POST['settings']['id'])
			$api->smarty->assign($api->exec('notifier.gateway.get', array('type' => $_POST['settings']['id'])));
		if ($_POST['settings']['name'] == 'message_type')
			$api->smarty->assign($api->exec('notifier.gateway.get'));
		//
		$api->smarty->assign($api->exec('module.get'));
		//
		return array('html' => $api->smarty->fetch('notifier/settings/settings_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('notifier.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('notifier.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		return array('data' => $api->exec('notifier.settings.set', $_POST['settings']));
	}

}}

?>
