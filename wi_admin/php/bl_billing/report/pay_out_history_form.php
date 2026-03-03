<?php

namespace bl_billing\report{
class pay_out_history_form
{
	const PAY_OUT=  -1; // списание с ЛС

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.REPORT.PAY_OUT_HISTORY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => self::PAY_OUT)));
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('tree' => '1'))); // дерево тарифов
		//$api->smarty->assign($api->exec('bl_billing.tariff.get', array('result' => 'tariff', 'contract_id' => '0'))); // не отображаем персональные тарифные планы в списке
		$api->smarty->assign($api->exec('bl_billing.service.get', array('result' => 'service', 'basic_service' => '0'))); // только доп. услуги
		$api->smarty->assign($api->exec('bl_billing.service_class.get', array('loaded' => '1')));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		$api->smarty->assign($api->exec('bl_admin.admin.get'));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'pay_out_history', 'param' => 'pay_out_history')));
		//
		$api->smarty->assign($api->exec('bl_billing.customer_group.get', array('extra_group' => '0')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/pay_out_history_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.REPORT.PAY_OUT_HISTORY');
		//
		$api->smarty->assign($api->exec('bl_billing.payment.get', $_POST['pay_out_history']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		$customer_group_= $api->exec('bl_billing.customer_group.get', array('extra_group' => '0'))['customer_group'];
		$customer_group= [];
		foreach ($customer_group_ as $g) $customer_group[$g['id']]= $g;
		$api->smarty->assign('customer_group', $customer_group);
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'pay_out_history', 'param' => 'pay_out_history')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/report/pay_out_history_result.tpl'));
	}

	static function API_export($api)
	{
		$api->require_priv('BL_BILLING.REPORT.PAY_OUT_HISTORY');
		//
		$_POST['pay_out_history']['limit_offset']= 0;
		$_POST['pay_out_history']['limit_rows']= 0;
		//
		$api->smarty->assign($api->exec('bl_billing.payment.get', $_POST['pay_out_history']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency', 'account_type'))));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		$customer_group_= $api->exec('bl_billing.customer_group.get', array('extra_group' => '0'))['customer_group'];
		$customer_group= [];
		foreach ($customer_group_ as $g) $customer_group[$g['id']]= $g;
		$api->smarty->assign('customer_group', $customer_group);
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'pay_out_history', 'param' => 'pay_out_history')));
		//
		$text= $api->smarty->fetch('bl_billing/report/pay_out_history_export.tpl');
		$export= iconv('UTF-8//IGNORE', 'windows-1251//IGNORE', $text);
		//
		ob_clean();
		header('Content-Type: text/csv');
		header('Content-Disposition: inline; filename="pay_out_history.csv"');
		print $export;
		//
		return;
	}

}}

?>
