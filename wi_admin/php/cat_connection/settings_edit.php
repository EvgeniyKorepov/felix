<?php

namespace cat_connection{
class settings_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$component= $_POST['component'];
		//
		if (!$component)
		{
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
			//
			$data= $api->exec('cat_connection.settings.get', $_POST['settings'])[$_POST['settings']['name']];
			if ($data) ksort($data);
			$api->smarty->append('settings', array('data' => $data), true);
			//
			return array('html' => $api->smarty->fetch('cat_connection/settings/settings_edit.tpl'));
		}
		else if ($component == 'param')
		{
			return array('html' => $api->smarty->fetch('cat_connection/settings/param_edit_form.tpl'));
		}
		else if ($component == 'check')
		{
			return array('html' => $api->smarty->fetch('cat_connection/settings/check_edit_form.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('cat_connection.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('cat_connection.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		return array('data' => $api->exec('cat_connection.settings.set', $_POST['settings']));
	}

}}

?>
