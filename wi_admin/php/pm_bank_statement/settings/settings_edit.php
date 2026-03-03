<?php

namespace pm_bank_statement\settings{
class settings_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$component= $_POST['component'];
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('pm_bank_statement.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		if (!$component) {
			switch ($_POST['settings']['name'])
			{
				case 'recipient':
				{
					break;
				}
				case 'format':
				{
					$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '1')));
					break;
				}
			}
			//
			return array('html' => $api->smarty->fetch('pm_bank_statement/settings/settings_edit.tpl'));
		}
		else if ($component == 'info') {
			return array('html' => $api->smarty->fetch('pm_bank_statement/settings/info_edit_form.tpl'));
		}
		else if ($component == 'recipient') {
			return array('html' => $api->smarty->fetch('pm_bank_statement/settings/recipient_edit_form.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('pm_bank_statement.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('pm_bank_statement.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		return array('data' => $api->exec('pm_bank_statement.settings.set', $_POST['settings']));
	}

}}

?>
