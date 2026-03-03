<?php

namespace service_phone{
class settings_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('service_phone.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		switch ($_POST['settings']['name'])
		{
			case 'service_phone_scheme':
			{
				$api->smarty->assign($api->exec('service_phone.settings.get', array('name' => 'agent')));
				break;
			}
		}
		//
		return array('html' => $api->smarty->fetch('service_phone/settings/settings_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('service_phone.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('service_phone.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		return array('data' => $api->exec('service_phone.settings.set', $_POST['settings']));
	}

}}

?>
