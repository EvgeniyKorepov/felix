<?php

namespace bl_inventory\inv_movement{
class inv_movement_customer_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.NEW');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		if ($module['bl_billing'])
		{
			$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '-1')));
			$customer_id= $_POST['customer_id'];
			if ($customer_id)
			{
				$api->smarty->assign($api->exec('bl_billing.account.get', array('customer_id' => $customer_id)));
				$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('customer_id' => $customer_id)));
			}
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type'))));
		}
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => 'sn_type')));
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_movement/inv_movement_customer_form.tpl'));
	}
	//
	static function API_set($api)
	{
		$api->require_priv('BL_INVENTORY.INV_MOVEMENT.NEW');
		//
		$_POST['inv_movement']['admin_id']= $api->admin_id;
		//
		$payment= $_POST['payment'];
		if ($payment)
		{
			$payment['oper']= '-1'; // PAY_OUT
			$result= $api->exec('bl_billing.payment.set', $payment);
			$_POST['inv_movement']['inv_movement_item'][0]['payment_id']= $result['payment_id']; // передаем ID списания ДС
		}
		//
		return array('data' => $api->exec('bl_inventory.inv_movement.set', $_POST['inv_movement']));
	}
}}

?>
