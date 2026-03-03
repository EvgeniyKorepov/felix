<?php

namespace bl_billing\settings{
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
		$data= $api->exec('bl_billing.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		switch ($_POST['settings']['name'])
		{
			case 'account_type':
			{
				$api->smarty->assign($api->exec('bl_billing.service_class.get', array('loaded' => '1', 'options' => '1')));
				break;
			}
			case 'personal_account_type':
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'customer_type'))));
				break;
			}
			case 'customer_contact_type':
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_type'))));
				if (@$api->exec('module.check', array('name' => 'notifier'))['errno'] == '0') // проверяем что модуль загружен
					$api->smarty->assign($api->exec('notifier.settings.get', array('name' => 'notify_delivery')));
				break;
			}
			case 'customer_document_type':
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_document_form', 'customer_type'))));
				break;
			}
			case 'autofill':
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('autofill'))));
				break;
			}
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/settings/settings_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('bl_billing.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('bl_billing.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		//
		return array('data' => $api->exec('bl_billing.settings.set', $_POST['settings']));
	}

}}

?>
