<?php

namespace bl_customer_portal\account{
class account_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_CUSTOMER_PORTAL.ACCOUNT.GET');
		//
		$customer_id= $_POST['customer_portal_account']['customer_id'];
		$customer_portal_account_id= $_POST['customer_portal_account']['id'];
		//
		$customer_portal_account= $api->exec('bl_customer_portal.account.get',
			array('id' => $customer_portal_account_id, 'customer_id' => $customer_id))['customer_portal_account'];
		$api->smarty->assign('customer_portal_account', $customer_portal_account);
		$api->smarty->assign($api->exec('bl_billing.account.get', array('customer_id' => $customer_id)));
		//
		$api->smarty->assign($api->exec('bl_customer_portal.settings.get', array('name' => 'account_active')));
		$api->smarty->assign($api->exec('bl_customer_portal.settings.get', array('name' => 'profile')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'account_type')));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/account/account_edit_form.tpl'));
	}

	static function API_make_credentials($api)
	{
		$api->require_priv('BL_CUSTOMER_PORTAL.ACCOUNT.GET');
		//
		$_POST['customer_portal_account']['id']= '0';
		return array('data' => $api->exec('bl_customer_portal.account.get', $_POST['customer_portal_account']));
	}

	static function API_set($api)
	{
		$customer_portal_account_id= $_POST['customer_portal_account']['id'];
		//
		$customer_portal_account_id
			?$api->require_priv('BL_CUSTOMER_PORTAL.ACCOUNT.SET')
			:$api->require_priv('BL_CUSTOMER_PORTAL.ACCOUNT.NEW');
		//
		return array('data' => $api->exec('bl_customer_portal.account.set', $_POST['customer_portal_account']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_CUSTOMER_PORTAL.ACCOUNT.DEL');
		//
		return array('data' => $api->exec('bl_customer_portal.account.del', $_POST['customer_portal_account']));
	}

}}

?>
