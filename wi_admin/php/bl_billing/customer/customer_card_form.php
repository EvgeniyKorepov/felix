<?php

namespace bl_billing\customer{
class customer_card_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$component= $_POST['component'];
		$customer_id= $_POST['customer']['id'];
		//
/*		if (!$customer_id && $_POST['account']) {
			$account_id= $_POST['account']['id'];
			// получаем ID абонента по ID учетной записи
			if ($account_id) {
				$account= $api->smarty->assign($api->exec('bl_billing.account.get', array('id' => $account_id, 'result' => 'account')))['account'];
				$customer_id= $account['customer_id'];
			}
		}*/
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$module= array();
		if (!$component || $component == 'account')
		{// получаем список загруженных модулей
			$module= $api->exec('module.get')['module'];
			//
			if (!$module['bl_nms']) // модуль мониторинга не загружен в данном демоне
			{// проверяем что модуль доступен удаленно (из другого демона)
				$method= $api->exec('method.check', array('name' => array('bl_nms.*')))['method'];
				if ($method['bl_nms.*']) $module['bl_nms']= 1;
			}
			//
			$api->smarty->assign('module', $module);
		}
		if (!$component)
		{
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $customer_id)));
			$api->smarty->assign($api->exec('bl_billing.customer_contact.get', array('customer_id' => $customer_id)));
			// получаем информацию обо всех учетных записях
			$service_class= $api->exec('bl_billing.service_class.get', array('loaded' => '1', 'options' => '1'))['service_class'];
			$account= $api->exec('bl_billing.account.get', array('customer_id' => $customer_id))['account'];
			foreach ($account as &$a)
			{
				$a['account_service']= $api->exec('bl_billing.account_service.get', array(
					'account_id' => $a['id'],
					'result' => array('account_service', 'account_service.service', 'account_service.billing_period')
					))['account_service'];
				$a['service_class']= $service_class;
				foreach ($a['service_class'] as &$sc)
				{// получаем информацию о параметрах подключения к услугам для данной учетной записи
					$sc['account_params']= $api->exec($sc['module_name'].'.account_params.get', array('account_id' => $a['id']))['account_params'];
				}
				unset($sc);
				// получаем информацию о подключенных скидках
				$a['account_discount']= $api->exec('bl_billing.account_discount.get', array(
					'account_id' => $a['id'],
					'result' => array('account_discount', 'account_discount.discount')
					))['account_discount'];
				//
				if ($module['bl_nms'] && $module['cat_connection']) // проверяем что модули загружены
				{
					// получаем IP оборудования из параметров подключения
					$connection_id= $a['connection_id'];
					if ($connection_id)
					{
						$connection= $api->exec('cat_connection.connection.get', array('id' => ($connection_id)))['connection'];
						$_POST['connection']= $connection;
						// получаем список текущих аварий
						$a['alert']= @\bl_nms\alert\alert::get($api);
					}
				}
				//
				if ($a['account_tariff']['next_tariff']['id']) { // если запланировано переключение на другой тарифный план, получаем стоимость переключения
					$from_tariff_id= $a['account_tariff']['tariff']['id'];
					if ($from_tariff_id) {
						$to_tariff_id= $a['account_tariff']['next_tariff']['id'];
						$tariff_transition=	$api->exec('bl_billing.tariff_transition.get',
							array('from_tariff_id' => $from_tariff_id, 'to_tariff_id' => $to_tariff_id))['tariff_transition'];
						$a['account_tariff']['next_tariff']['price_transition']= $tariff_transition['price_transition'];
					}
				}
				// получаем список шаблонов договоров (для печати)
				if ($a['contract_id']) {
					$contract_template= $api->exec('bl_billing.settings.get', array('name' => 'contract_template'))['contract_template'];
					//
					$contract= $api->exec('bl_billing.contract.get', array('id' => $a['contract_id']))['contract'];
					$contract_template_id= $contract['basic_contract']['data']['contract_template'];
					if (!is_null($contract_template_id)) {
						if (is_scalar($contract_template_id)) $contract_template_id= array($contract_template_id => 1);
						if (is_array($contract_template_id))
							foreach ($contract_template as $id => $v) {
								$vv= @$contract_template_id[$id];
								if (!isset($vv)) unset($contract_template[$id]);
							}
						$api->smarty->assign('contract_template', $contract_template);
					}
				}
				//
				if ($module['bl_fiber']) // проверяем что модуль загружен
				{// проверяем что подключение абонента есть на схеме ВОЛС
					$connection_id= $a['connection_id'];
					if ($connection_id) {
						$node= $api->exec('bl_fiber.node.get', array('node_type_id' => '401', 'connection_id' => $connection_id))['node'];
						if ($node) {
							$a['fiber_map_id']= $node[0]['map_id'];
							$a['fiber_node_id']= $node[0]['id'];
						}
					}
				}

			}
			unset($a);
			//
			$api->smarty->assign('account', $account);
			// передаем привилегии на просмотр/отправку уведомлений, просмотр схем ВОЛС
			$api->smarty->assign($api->get_priv(array('BL_BILLING.CUSTOMER_MESSAGE.GET', 'BL_BILLING.CUSTOMER_MESSAGE.SEND_ONE', 'BL_FIBER.MAP.GET')));
		}
		if (!$component || $component == 'account')
		{
			if ($module['cat_connection']) // проверяем что модуль загружен
			{
				$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type', 'connection_status'))));
			}
			if ($module['cat_address']) // проверяем что модуль загружен
				$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'address_type')));
			if ($module['bl_customer_portal']) // проверяем что модуль загружен
			{
				$api->smarty->assign($api->exec('bl_customer_portal.account.get', array('customer_id' => $customer_id, 'account_id' => '0')));
				$api->smarty->assign($api->exec('bl_customer_portal.settings.get', array('name' => 'profile')));
			}
			if ($module['bl_inventory']) // проверяем что модуль загружен
			{
				$location_type= '12'; // тип размещения ТМЦ - Абонент
				$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => 'sn_type')));
				$api->smarty->assign($api->exec('bl_inventory.inv_item.get', array('location_type' => $location_type, 'location_id' => $customer_id)));
			}
			//
			$customer_extra_group= [];
			$customer_group= $api->exec('bl_billing.customer_group.get', array('extra_group' => '1'))['customer_group'];
			foreach ($customer_group as $id => $group) {
				$customer_extra_group[$group['id']]= $group;
			}
			$api->smarty->assign('customer_extra_group', $customer_extra_group);
		}
		if ($component == 'account')
		{
			// получаем информацию по заданной учетной записи
			return;
		}
		//
		// история платежей
		//
		if (!$component || $component == 'payment_table')
		{
			$params= array();
			//
			$admin_settings_payment_table= $api->exec('bl_admin.settings.get',
				array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'payment_table', 'param' => 'payment_table'))['admin_settings']['payment_table'];
			$api->smarty->assign('admin_settings_payment_table', $admin_settings_payment_table);
			//
			if ($admin_settings_payment_table['show_deleted']) $params['deleted']= '';
			//
			$params['limit_rows']= $_POST['payment_limit_rows'];
			//
			if (!isset($params['limit_rows']))
			{
				$params['limit_rows']= $api->smarty->getTemplateVars('admin_settings_payment_table')['default_limit_rows'];
				if (!$params['limit_rows']) $params['limit_rows']= 10;
				$api->smarty->assign('payment_limit_rows', $params['limit_rows']);
			}
			$params['limit_offset']= $_POST['payment_limit_offset'];
			$params['customer_id']= $customer_id;
			$params['get_total']= '1';
			$params['sort']= 'payment.id';
			$params['sort_desc']= '1';
			//
			$payment_result= $api->exec('bl_billing.payment.get', $params);
			$payment= $payment_result['payment'];
			//
			if ($admin_settings_payment_table['column'] && $admin_settings_payment_table['column']['payment.balance'] && $customer_id)
			{// заполняем значения поля "баланс"
				// получаем текущие балансы лицевых счетов
				$personal_account= $api->exec('bl_billing.personal_account.get', array('customer_id' => $customer_id))['personal_account'];
				$balances= [];
				foreach ($personal_account as $pa) {
					$balances[$pa['id']]= $pa['balance'];
				}
				if ($params['limit_offset']) {
					$params2= $params;
					$params2['limit_rows']= $params['limit_offset'];
					$params2['limit_offset']= '0';
					$payment2= $api->exec('bl_billing.payment.get', $params2)['payment'];
					// вычисляем балансы (после выполнения платежа)
					foreach ($payment2 as $p) {
						$personal_account_id= $p['personal_account_id'];
						$balance= $balances[$personal_account_id];
						$balances[$personal_account_id]= $balance - $p['sum']*$p['oper'];
					}
				}
				// вычисляем балансы (после выполнения платежа)
				foreach ($payment as &$p) {
					$personal_account_id= $p['personal_account_id'];
					$balance= $balances[$personal_account_id];
					$p['balance']= $balance;
					$balances[$personal_account_id]= $balance - $p['sum']*$p['oper'];
				}
			}
			//
			$api->smarty->assign('payment', $payment);
			$api->smarty->assign('payment_total', $payment_result['total']);
			$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
			//
			if ($component)
			{
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type', 'receipt_status'))));
				return array('html' => $api->smarty->fetch('bl_billing/payment/payment_table_view.tpl'));
			}
		}
		//
		// история платежных документов
		//
		if (!$component || $component == 'invoice_table')
		{
			// проверяем возможность работы с платежными документами для данного абонента
			$result= $api->exec('bl_billing.invoice_type.get', array('customer_id' => $customer_id));
			if ($result['invoice_type'])
			{//
				$api->smarty->assign('invoice_ability', 1);
				//
				$api->smarty->assign('admin_settings_invoice_table', $api->exec('bl_admin.settings.get',
					array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'invoice_table', 'param' => 'invoice_table'))['admin_settings']['invoice_table']);
				$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
				//
				$params= array();
				//
				$params['limit_rows']= $_POST['invoice_limit_rows'];
				//
				if (!isset($params['limit_rows']))
				{
					$params['limit_rows']= $api->smarty->getTemplateVars('admin_settings_invoice_table')['default_limit_rows'];
					if (!$params['limit_rows']) $params['limit_rows']= 10;
					$api->smarty->assign('invoice_limit_rows', $params['limit_rows']);
				}
				$params['customer_id']= $customer_id;
				$params['limit_offset']= $_POST['invoice_limit_offset'];
				$params['get_total']= '1';
				$params['sort']= 'invoice.id';
				$params['sort_desc']= '1';
				//
				$api->smarty->assign($api->exec('bl_billing.invoice.get', $params));
				$api->smarty->assign('invoice_total', $api->smarty->getTemplateVars('total'));
				$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
				if ($component)
				{
					$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type'))));
					return array('html' => $api->smarty->fetch('bl_billing/invoice/invoice_table_view.tpl'));
				}
			}
		}
		//
		//	история заявок
		//
		if ((!$component || $component == 'order_table') && $module['bl_oms'])
		{
			$params= array();
			//
			$api->smarty->assign('admin_settings_order_table',$api->exec('bl_admin.settings.get',
				array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'order_table', 'param' => 'order_table'))['admin_settings']['order_table']);
			//
			$params['limit_rows']= $_POST['order_limit_rows'];
			//
			if (!isset($params['limit_rows']))
			{
				$params['limit_rows']= $api->smarty->getTemplateVars('admin_settings_order_table')['default_limit_rows'];
				if (!$params['limit_rows']) $params['limit_rows']= 10;
				$api->smarty->assign('order_limit_rows', $params['limit_rows']);
			}
			$params['limit_offset']= $_POST['order_limit_offset'];
			$params['customer_id']= $customer_id;
			$params['get_total']= '1';
			$params['sort']= 'order.id';
			$params['sort_desc']= '1';
			//
			$api->smarty->assign($api->exec('bl_oms.order.get', $params));
			$api->smarty->assign('order_total', $api->smarty->getTemplateVars('total'));
			if ($component)
			{
				return array('html' => $api->smarty->fetch('bl_oms/order/order_table_view.tpl'));
			}
		}
		//
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get',
			array('name' => array('customer_type', 'customer_contact_type', 'customer_document_type', 'contract_status', 'currency', 'personal_account_type',
			'account_block_type', 'account_type', 'receipt_status'
			))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer/customer_card_form.tpl'));
	}


}}

?>
