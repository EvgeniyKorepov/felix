<?php

namespace bl_billing\personal_account{
class personal_account_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.PERSONAL_ACCOUNT.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.personal_account.get', $_POST['personal_account']));
		if ($_POST['personal_account']['customer_id'])
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $_POST['personal_account']['customer_id'], 'result' => 'customer')));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'personal_account_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/personal_account/personal_account_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$personal_account_id= $_POST['personal_account']['id'];
		//
		$personal_account_id
			?$api->require_priv('BL_BILLING.PERSONAL_ACCOUNT.SET')
			:$api->require_priv('BL_BILLING.PERSONAL_ACCOUNT.NEW');
		//
		return array('data' => $api->exec('bl_billing.personal_account.set', $_POST['personal_account']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.PERSONAL_ACCOUNT.DEL');
		//
		return array('data' => $api->exec('bl_billing.personal_account.del', $_POST['personal_account']));
	}

	static function API_make_num($api)
	{
		$api->require_priv('BL_BILLING.PERSONAL_ACCOUNT.GET');
		//
		$params= array('num_format' => $_POST['num_format']);
		//
		if ($_POST['customer_id'] && strpos($_POST['num_format'], '$contract') !== false)
		{
			$result= $api->exec('bl_billing.contract.get', array('customer_id' => $_POST['customer_id'], 'result' => 'contract'));
			if ($result['contract'])
			{
				$params['vars']= array('contract' => end($result['contract'])['num']);
			}
		}
		//
		return array('data' => $api->exec('bl_billing.personal_account.make_num', $params));
	}

}}

?>
