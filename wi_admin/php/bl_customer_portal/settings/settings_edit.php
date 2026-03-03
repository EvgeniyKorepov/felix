<?php

namespace bl_customer_portal\settings{

class settings_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('bl_customer_portal.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		if ($_POST['settings']['name'] == 'profile')
		{
			foreach (['web', 'app'] as $t) {
				$profile_priv= $api->exec('bl_customer_portal.profile_priv.get',
					array(
						'profile_id' => $_POST['settings']['id'],
						'tree' => '1',
						'priv_type' => $t.'_menu',
						'profile_priv' => 'profile_'.$t.'_priv',
						'check_config' => '1',
						'mark_available' => '1'
						))['profile_priv'];
				//
				$api->smarty->assign('profile_'.$t.'_priv', $profile_priv);
			}
		}
		//
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/settings/settings_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('bl_customer_portal.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('bl_customer_portal.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		$result= array('data' => $api->exec('bl_customer_portal.settings.set', $_POST['settings']));
		if ($_POST['settings']['name'] == 'profile')
		{
			$profile_id= $_POST['settings']['id'];
			if ($_POST['settings']['new_id']) $profile_id= $result['profile']['id'];
			//
			if ($profile_id)
				foreach (['web', 'app'] as $type)
				{
					$api->exec('bl_customer_portal.settings.set', array('name' => 'profile_'.$type.'_priv', 'id' => $profile_id,
						'data' => array ('menu' => explode(' ', $_POST['profile_'.$type.'_priv']))
					));
				}
		}
		return $result;
	}

}}

?>
