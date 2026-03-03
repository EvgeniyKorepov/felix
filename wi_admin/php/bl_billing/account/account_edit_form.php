<?php

namespace bl_billing\account{
class account_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$component= $_POST['component'];
		$account_id= $_POST['account']['id'];
		//
		$module= array();
		if (!$component)
		{// получаем список загруженных модулей
			$module= $api->exec('module.get')['module'];
			$api->smarty->assign('module', $module);
		}
		//
		$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['account']));
		$customer_id= $api->smarty->getTemplateVars('account')['customer_id'];
		//
		if ($account_id)
		{
			$tariff_id= $api->smarty->getTemplateVars('account')['account_tariff']['tariff']['id'];
			if ($tariff_id)	$api->smarty->assign($api->exec('bl_billing.tariff_service.get', array('tariff_id' => $tariff_id)));
			$api->smarty->assign($api->exec('bl_billing.account_service.get', array(
				'account_id' => $account_id
				)));
			//
			// получаем информацию о подключенных скидках
			$api->smarty->assign($api->exec('bl_billing.account_discount.get', array(
				'account_id' => $account_id
				)));
			$api->smarty->assign($api->exec('bl_billing.discount_group.get', array('tree' => '1')));
			//


		}
		if ($component == 'account_tariff')
		{
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
			return array('html' => $api->smarty->fetch('bl_billing/account/account_tariff_view.tpl'));
		}
		//
		//
		if ($account_id)
		{
			// получаем список типов услуг у которых поддерживается конфигурирование параметров подключения к услуге
			$service_class= $api->exec('bl_billing.service_class.get', array('loaded' => '1', 'options' => '1'))['service_class'];
			foreach ($service_class as &$sc)
			{// получаем информацию о параметрах подключения к услугам для данной учетной записи
				$sc['account_params']= $api->exec($sc['module_name'].'.account_params.get', array('account_id' => $account_id))['account_params'];
			}
			$api->smarty->assign('service_class', $service_class);
		}
		//
		//
		if ($component == 'account_params_table')
			return array('html' => $api->smarty->fetch('bl_billing/account/account_params_table_view.tpl'));

		//
		$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => $customer_id, 'pricelist' => '1')));
		$api->smarty->assign($api->exec('bl_billing.personal_account.get', array('customer_id' => $customer_id)));

		// список персональных прайслистов для всех договоров данного пользователя
		$api->smarty->assign('personal_pricelist', $api->exec('bl_billing.pricelist.get', array('customer_id' => $customer_id))['pricelist']);
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' =>
			array('account_type', 'account_block_type', 'contract_status', 'currency'))));

		if (@$api->exec('module.check', array('name' => 'cat_connection'))['errno'] == '0') // проверяем что модуль загружен
		{
			$api->smarty->assign('cat_connection', '1');
			$api->smarty->assign($api->exec('cat_connection.connection.get', array('customer_id' => $customer_id)));
			$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type'))));
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/account/account_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$account_id= $_POST['account']['id'];
		//
		$account_id
			?$api->require_priv('BL_BILLING.ACCOUNT.SET')
			:$api->require_priv('BL_BILLING.ACCOUNT.NEW');
		//
		$result= $api->exec('bl_billing.account.set', $_POST['account']);
		if (!$account_id) $account_id= $result['account']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.account.get', array('id' => $account_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT.DEL');
		//
		return array('data' => $api->exec('bl_billing.account.del', $_POST['account']));
	}

	static function API_account_service_detach($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_SERVICE.DETACH');
		//
		$account_id= $_POST['account_id'];
		$account_service_id= $_POST['account_service_id'];
		//
		return array('data' => $api->exec('bl_billing.account_service.detach',
			array('account_id' => $account_id, 'account_service_id' => $account_service_id)));
	}

	static function API_account_discount_detach($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_DISCOUNT.DETACH');
		//
		$account_id= $_POST['account_id'];
		$account_discount_id= $_POST['account_discount_id'];
		//
		return array('data' => $api->exec('bl_billing.account_discount.detach',
			array('account_id' => $account_id, 'account_discount_id' => $account_discount_id)));
	}

}}

?>
