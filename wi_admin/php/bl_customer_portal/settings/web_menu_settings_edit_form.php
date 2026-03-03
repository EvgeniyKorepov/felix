<?php

namespace bl_customer_portal\settings{
class web_menu_settings_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_customer_portal.settings.get',
			array('name' => 'profile_web_data', 'id' => $_POST['profile_id'], 'param' => $_POST['menu_id'])));
		//
		$api->smarty->assign($api->exec('bl_customer_portal.profile_priv.get',
			array('profile_id' => $_POST['profile_id'], 'tree' => '1', 'priv_type' => 'web_menu', 'check_config' => '1', 'mark_available' => '1')));
		//
		if (preg_match('/^\.personal_account\.new_payment\.(\S*)\.(\S*)$/', $_POST['menu_id'], $matches))
		{
			$profile_priv= $api->smarty->getTemplateVars('profile_priv');
			$payment_service= $profile_priv['.']['group']['personal_account']['group']['new_payment']['group'][$matches[1]]['group'][$matches[2]];
			//
			$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '1')));
			//
			$daemon_name= $api->exec('module.info')['daemon_name'];
			$payment_service['daemon_name']= $daemon_name;
			$api->smarty->assign($api->exec('bl_admin.module_config.get', array('daemon_name' => $daemon_name, 'module_name' => $payment_service['module_name'])));
			//
			$api->smarty->assign('payment_service', $payment_service);
		}
		else if ($_POST['menu_id'] == '.personal_account.autopay') {
			$api->smarty->assign($api->exec('service_autopay.settings.get', array('name' => 'autopay_method')));
		}
		else if ($_POST['menu_id'] == '.support.settings.contract.customer_document_update') {
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_document_type'))));
		}
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/settings/web_menu_settings_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		$_POST['settings']['name']= 'profile_web_data';
		$_POST['settings']['id']= $_POST['profile_id'];
		$_POST['settings']['param']= $_POST['menu_id'];
		if (!array_key_exists('data', $_POST['settings'])) $_POST['settings']['data']= NULL;
		//
		return array('data' => $api->exec('bl_customer_portal.settings.set', $_POST['settings']));
	}

}}

?>
