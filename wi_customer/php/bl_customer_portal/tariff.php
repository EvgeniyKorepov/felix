<?php

namespace bl_customer_portal{
class tariff
{

	static function API_info($api)
	{
		$tariff_id= $_POST['tariff_id'];
		if (!isset($tariff_id))	$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
		if (!$tariff_id) return array('action_id' => $api->session->trim_menu_id(-1));
		// получаем параметры тарифного плана
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $tariff_id)));
		$api->smarty->assign($api->exec('bl_billing.tariff_service.get', array('tariff_id' => $tariff_id)));
		$api->smarty->assign($api->exec('bl_billing.service_group.get', array('result' => 'service_group', 'tariff_service_group' => '1')));
		//
		if ($tariff_id != $api->session->account['account_tariff']['tariff']['id']) {
			// получаем стоимость перехода на данный тарифный план
			$from_tariff_id= $api->session->account['account_tariff']['tariff']['id'];
			$api->smarty->assign($api->exec('bl_billing.tariff_transition.get', array('from_tariff_id' => $from_tariff_id, 'to_tariff_id' => $tariff_id)));
		}
		$api->smarty->assign('allow_tariff_change', isset($api->session->method['.account.tariff_select.tariff_info.tariff_change']));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/tariff_info.tpl'));
	}

	static function API_select($api)
	{
		if ($api->session->account['pricelist_id'])
		{
			$pricelist_id= $api->session->account['pricelist_id'];
			// получаем список доступных абоненту тарифных планов (для текущей учетной записи)
			$api->smarty->assign($api->exec('bl_billing.pricelist_tariff.get', array('pricelist_id' => $pricelist_id)));
			// получаем параметры текущего тарифного плана
			$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
			if ($tariff_id)
			{
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $tariff_id)));
				$api->smarty->assign($api->exec('bl_billing.tariff_transition.get', array('from_tariff_id' => $tariff_id)));
			}
			//
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		}
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/tariff_select.tpl'));
	}

	static function API_change($api)
	{
		$account_id= $api->session->account['id'];
		$tariff_id= $_POST['tariff_id'];
		$method= $_POST['method'];
		//
		// проверяем: подключен ли "Обещанный платеж" (если да, запрещаем смену арифного плана)
		$account_service= $api->exec('bl_billing.account_service.get',
			array('account_id' => $account_id, 'service_class_id' => '5', 'result' => array('account_service')))['account_service'];
		$service_promised_payment= count($account_service);
		//
		$api->smarty->assign('service_promised_payment', $service_promised_payment);
		//
		//
		if ($method == 'do_change' && !$service_promised_payment)
		{
			if ($_POST['tariff_change_mode'] == 'change_now')
			{
				$api->exec('bl_billing.account.tariff_change',
					array('account_id' => $account_id, 'tariff_id' => $tariff_id, 'options' => array ('check_pricelist' => '1')));
				$api->smarty->assign('tariff_change', '1');
			}
			else
			{
				$api->exec('bl_billing.account.set',
					array('id' => $account_id, 'next_tariff_id' => $tariff_id, 'check_next_tariff_pricelist' => '1'));
				$api->smarty->assign('tariff_change', '2');
			}
			//
			$api->session->reload(); // перезагружаем данные сессии
			//
			return array('action_id' => $api->session->trim_menu_id(-1));
		}
		else if ($method == 'cancel')
		{
			return array('action_id' => $api->session->trim_menu_id(-1));
		}
		// получаем параметры тарифного плана
		$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $tariff_id)));
		// получаем данные о блокировке учетной записи
		$api->smarty->assign($api->exec('bl_billing.account.get', array('id' => $account_id, 'result' => array('account'))));
		// получаем стоимость перехода на данный тарифный план
		$from_tariff_id= $api->session->account['account_tariff']['tariff']['id'];
		$api->smarty->assign($api->exec('bl_billing.tariff_transition.get', array('from_tariff_id' => $from_tariff_id, 'to_tariff_id' => $tariff_id)));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/tariff_change.tpl'));
	}

}}

?>
