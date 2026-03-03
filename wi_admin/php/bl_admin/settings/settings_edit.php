<?php

namespace bl_admin\settings{
class settings_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('bl_admin.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		//
		switch ($_POST['settings']['name'])
		{
			case 'ext_auth':
			{
				$module= array();
				{// получаем список загруженных модулей
					$module= $api->exec('module.get')['module'];
					//
					if (!$module['notifier']) // модуль уведомлений не загружен в данном демоне
					{// проверяем что модуль доступен удаленно (из другого демона)
						$method= $api->exec('method.check', array('name' => array('notifier.*')))['method'];
						if ($method['notifier.*']) $module['notifier']= 1;
					}
					//
					$api->smarty->assign('module', $module);
				}
				if ($module['notifier'])
					$api->smarty->assign($api->exec('notifier.gateway.get', array('type' => 'sms')));

				break;
			}
		}





		return array('html' => $api->smarty->fetch('bl_admin/settings/settings_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('bl_admin.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('bl_admin.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		return array('data' => $api->exec('bl_admin.settings.set', $_POST['settings']));
	}

}}

?>
