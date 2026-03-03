<?php

namespace bl_admin\admin{
class admin_edit_page
{
	const SU_ID = -1; // идентификатор суперпользователя

	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.admin.get', $_POST['admin']));
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('hidden' => '2')));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'ext_auth')));
		// получаем список доступных пунктов меню для администратора
		$api->smarty->assign('admin_menu', $api->exec('bl_admin.admin_priv.get',
			array('admin_id' => $_POST['admin']['id'], 'tree' => '1', 'priv_type_id' => '1', 'mark_available' => '1', 'check_config' => '1'))['admin_priv']);
		// получаем список привилегий для администратора
		$api->smarty->assign($api->exec('bl_admin.admin_priv.get',
			array('admin_id' => $_POST['admin']['id'], 'tree' => '1', 'priv_type_id' => '0', 'mark_available' => '1', 'check_config' => '1')));
		// получаем список дополнительных параметров доступа для администратора
		$api->smarty->assign('admin_extra', $api->exec('bl_admin.admin_priv.get',
			array('admin_id' => $_POST['admin']['id'], 'tree' => '1', 'priv_type_id' => '3', 'check_config' => '1', 'mark_available' => '1'))['admin_priv']);
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign('admin_id', $api->admin_id); // передаем id текущего администратора
		//
		$module= array();
		{// проверяем что модуль доступен удаленно (из другого демона)
			$method= $api->exec('@method.check', array('name' => array('notifier.*')))['method'];
			if ($method['notifier.*']) $module['notifier']= 1;
			$api->smarty->assign('module', $module);
		}
		//
		return array('html' => $api->smarty->fetch('bl_admin/admin/admin_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$admin_id= $_POST['admin']['id'];
		//
		$admin_id
			?$api->require_priv('BL_ADMIN.ADMIN.SET')
			:$api->require_priv('BL_ADMIN.ADMIN.NEW');
		//
		if ($_POST['admin']['password'])
		{
			$password= &$_POST['admin']['password'];
			$password= ($password != '')?sha1($password):'';
		}
		$result= $api->exec('bl_admin.admin.set', $_POST['admin']);
		if (!$admin_id) $admin_id= $result['admin']['id'];
		//
		if ($result['errno'] == '0' && $admin_id && $admin_id != self::SU_ID)
		{
			foreach ($_POST['admin_priv'] as $id => $priv)
			{
				$api->exec('bl_admin.admin_priv.set', array('admin_id' => $admin_id, 'priv_type_id' => $id, 'priv' => explode(' ', $priv)));
			}
		}
		//
		if ($admin_id == $api->admin_id)
		{// обновляем список список привилегий для текущей сессии (если был отредактирован текущий администратор)
			$api->exec('bl_admin.admin_session.check', array('uid' => $api->session_uid, 'update_admin_priv' => '1'));
		}
		//
		return array('data' => array_replace($result, $api->exec('bl_admin.admin.get', array('id' => $admin_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.DEL');
		//
		return array('data' => $api->exec('bl_admin.admin.del', $_POST['admin']));
	}

	static function API_copy($api)
	{
		$api->require_priv('BL_ADMIN.ADMIN.NEW');
		//
		$old_admin_id= $_POST['admin']['id'];
		$result= $api->exec('bl_admin.admin.copy', $_POST['admin']);
		$new_admin_id= $result['admin']['id'];
		//
		$module= $api->exec('module.get')['module']; // получаем список загруженных модулей
		foreach ($module as $m => $status) {// копируем доп. привилегии (для каждого загруженного модуля)
			$name= $m.'.settings.get';
			$method= $api->exec('method.check', array('name' => $name))['method'];
			if ($method[$name]) {
				$admin_extra= $api->exec($m.'.settings.get', array('name' => 'admin_extra', 'id' => $old_admin_id))['admin_extra'];
				if ($admin_extra)
					$api->exec($m.'.settings.set', array('name' => 'admin_extra', 'id' => $new_admin_id, 'data' => $admin_extra));
			}
		}
		//
		return array('data' => array_replace($result, $api->exec('bl_admin.admin.get', array('id' => $new_admin_id))));
	}


}}

?>
