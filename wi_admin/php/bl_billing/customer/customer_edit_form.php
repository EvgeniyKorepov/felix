<?php

namespace bl_billing\customer{
class customer_edit_form
{
	// поддерживаемые расширения
	static $extensions_= array(
		// личный кабинет абонента
		array('module_name' => 'bl_customer_portal', 'name' => 'customer_portal', 'classname' => 'bl_customer_portal\account\account_table_view', 'funcname' => 'API_get')
	);

	//
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$component= $_POST['component'];
		$customer_id= $_POST['customer']['id'];
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$module= array();
		if (!$component || $component == 'connection_table' || $component == 'account_table' || $component == 'extension')
		{// получаем список загруженных модулей
			$module= $api->exec('module.get')['module'];
			$api->smarty->assign('module', $module);
		}
		if (!$component || $component == 'customer_data_table')
		{
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $customer_id)));
			//
			$customer_extra_group= [];
			$customer_group= $api->exec('bl_billing.customer_group.get', array('extra_group' => '1'))['customer_group'];
			foreach ($customer_group as $id => $group) {
				$customer_extra_group[$group['id']]= $group;
			}
			$api->smarty->assign('customer_extra_group', $customer_extra_group);
			//
			if ($component)
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'customer_type')));
				return array('html' => $api->smarty->fetch('bl_billing/customer_data/customer_data_table_view.tpl'));
			}
		}
		if (!$component || $component == 'customer_contact_table')
		{
			$api->smarty->assign($api->exec('bl_billing.customer_contact.get', array('customer_id' => $customer_id)));
			if ($component)
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'customer_contact_type')));
				return array('html' => $api->smarty->fetch('bl_billing/customer_contact/customer_contact_table_view.tpl'));
			}
		}
		if (!$component || $component == 'customer_document_table')
		{
			$api->smarty->assign($api->exec('bl_billing.customer_document.get', array('customer_id' => $customer_id)));
			$api->smarty->assign($api->exec('bl_billing.customer_document_file.get', array('customer_id' => $customer_id)));
			if ($component)
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_document_type', 'customer_document_status'))));
				return array('html' => $api->smarty->fetch('bl_billing/customer_document/customer_document_table_view.tpl'));
			}
		}
		if (!$component || $component == 'contract_table')
		{
			$contract= $api->exec('bl_billing.contract.get', array('customer_id' => $customer_id))['contract'];
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'contract_template')));
			$api->smarty->assign('contract', $contract);

			if ($component)
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'contract_status')));
				return array('html' => $api->smarty->fetch('bl_billing/contract/contract_table_view.tpl'));
			}


		}
		if (!$component || $component == 'personal_account_table')
		{
			$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('customer_id' => $customer_id)));
			if ($component)
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'personal_account_type'))));
				return array('html' => $api->smarty->fetch('bl_billing/personal_account/personal_account_table_view.tpl'));
			}
		}
		if (!$component || $component == 'connection_table')
		{
			if ($module['cat_connection']) // проверяем что модуль загружен
			{
				$api->smarty->assign($api->exec('cat_connection.connection.get', array('customer_id' => $customer_id)));
				$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type', 'connection_status'))));
				if ($module['cat_address']) // проверяем что модуль загружен
					$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'address_type')));
				if ($component)
				{
					return array('html' => $api->smarty->fetch('cat_connection/connection_table_view.tpl'));
				}
			}
		}
		if (!$component || $component == 'account_table')
		{
			$service_class= $api->exec('bl_billing.service_class.get', array('loaded' => '1', 'options' => '1'))['service_class'];
			$account= $api->exec('bl_billing.account.get', array('customer_id' => $customer_id))['account'];
			foreach ($account as &$a)
			{
				$a['account_service']= $api->exec('bl_billing.account_service.get', array(
					'account_id' => $a['id'],
					'result' => array('account_service', 'account_service.service')
					))['account_service'];
				$a['service_class']= $service_class;
				foreach ($a['service_class'] as &$sc)
				{// получаем информацию о параметрах подключения к услугам для данной учетной записи
					$sc['account_params']= $api->exec($sc['module_name'].'.account_params.get', array('account_id' => $a['id']))['account_params'];
				}
				unset($sc);
			}
			unset($a);
			$api->smarty->assign('account', $account);
			if ($component)
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_block_type', 'contract_status', 'currency', 'account_type'))));
				//
				if ($module['cat_connection']) // проверяем что модуль загружен
					$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type'))));
				//
				return array('html' => $api->smarty->fetch('bl_billing/account/account_table_view.tpl'));
			}
		}
		if (!$component || $component == 'extension')
		{
			$extensions= array();
			foreach (self::$extensions_ as $ext)
			{
				if ($_POST['extension'] == $ext['name'] || !$component)
				{
					if ($module[$ext['module_name']]) // проверяем что модуль загружен
					{
						$ext_funcname= $ext['funcname'];
						if ($component) return $ext['classname']::$ext_funcname($api);
						else $extensions[$ext['name']]= $ext['classname']::$ext_funcname($api);
					}
				}
			}
			$api->smarty->assign('extensions', $extensions);
			if ($component) return array('html' => '');
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get',
			array('name' => array('customer_type', 'customer_contact_type', 'customer_document_type', 'contract_status', 'currency', 'personal_account_type',
			'account_block_type', 'account_type', 'customer_document_status'
			))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_edit_form.tpl'));
	}


}}

?>
