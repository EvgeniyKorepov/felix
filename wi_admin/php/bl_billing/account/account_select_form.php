<?php

namespace bl_billing\account{
class account_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$module= array();

		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('tree' => '1'))); // дерево тарифов
		$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => '0')));
		$api->smarty->assign($api->exec('bl_billing.pricelist.get', array('customer_id' => '0')));
		$api->smarty->assign($api->exec('bl_billing.customer_group.get', array('extra_group' => '0')));
		$api->smarty->assign('customer_extra_group', $api->exec('bl_billing.customer_group.get', array('extra_group' => '1'))['customer_group']);
		$api->smarty->assign($api->exec('bl_billing.service_class.get', array('loaded' => '1')));
		$api->smarty->assign($api->exec('bl_billing.service_group.get', array('tree' => '1'))); // дерево услуг
		$api->smarty->assign($api->exec('bl_billing.discount_class.get', array('loaded' => '1')));
		$api->smarty->assign($api->exec('bl_billing.discount_group.get', array('tree' => '1'))); // дерево скидок
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_block_type', 'account_type', 'customer_type'))));
		if ($module['cat_connection'])
			$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type', 'connection_status'))));
		if ($module['cat_address'])
			$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => array('address_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'account_select', 'param' => 'account_select')));
		//
		$api->smarty->assign($api->get_priv(array('BL_BILLING.CUSTOMER.EXPORT')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.GET');
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['account_select']));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_block_type', 'currency', 'account_type'))));
		if ($module['cat_connection'])
			$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'account_select', 'param' => 'account_select')));
		//
		$customer_extra_group= [];
		$customer_group= $api->exec('bl_billing.customer_group.get', array('extra_group' => '1'))['customer_group'];
		foreach ($customer_group as $id => $group) {
			$customer_extra_group[$group['id']]= $group;
		}
		$api->smarty->assign('customer_extra_group', $customer_extra_group);
		//
		$api->smarty->assign($api->get_priv(array('BL_BILLING.CUSTOMER_CONTACT.GET_LIST')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_select_result.tpl'));
	}

	static function API_export($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.EXPORT');
		//
		$_POST['account_select']['limit_offset']= 0;
		$_POST['account_select']['limit_rows']= 0;
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['account_select']));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_block_type', 'currency', 'account_type'))));
		if ($module['cat_connection'])
			$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'account_select', 'param' => 'account_select')));
		//
		$customer_extra_group= [];
		$customer_group= $api->exec('bl_billing.customer_group.get', array('extra_group' => '1'))['customer_group'];
		foreach ($customer_group as $id => $group) {
			$customer_extra_group[$group['id']]= $group;
		}
		$api->smarty->assign('customer_extra_group', $customer_extra_group);
		//
		$api->smarty->assign($api->get_priv(array('BL_BILLING.CUSTOMER_CONTACT.GET_LIST')));
		//
		$text= $api->smarty->fetch('bl_billing/account/account_select_export.tpl');
		$export= iconv('UTF-8//IGNORE', 'windows-1251//IGNORE', $text);
		//
		ob_clean();
		header('Content-Type: text/csv');
		header('Content-Disposition: inline; filename="customers.csv"');
		print $export;
		//
		return;
	}


}}

?>
