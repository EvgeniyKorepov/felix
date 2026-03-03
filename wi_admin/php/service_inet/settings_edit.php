<?php

namespace service_inet{
class settings_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('service_inet.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		switch ($_POST['settings']['name'])
		{
			case 'service_inet_scheme':
			{
				$api->smarty->assign($api->exec('service_inet.settings.get', array('name' => array('agent', 'protocol', 'dhcp'))));
				break;
			}
		}
		//
		return array('html' => $api->smarty->fetch('service_inet/settings/settings_edit.tpl'));
	}


	static function API_auto_param_form($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$data= ['errno' => 0];
		$api->smarty->assign($data);
		return array('html' => $api->smarty->fetch('service_inet/settings/auto_param_form.tpl'));
	}

	static function API_auto_param_table($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$data= ['errno' => 0];
		$api->smarty->assign($data);
		return array('html' => $api->smarty->fetch('service_inet/settings/auto_param_table.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('service_inet.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('service_inet.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		return array('data' => $api->exec('service_inet.settings.set', $_POST['settings']));
	}

}}

?>
