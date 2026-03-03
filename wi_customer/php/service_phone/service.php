<?php


namespace service_phone{
class service
{
	const MODULE_NAME= 'service_phone';
	//


	//
	static function info($api)
	{
		$account_service_id= $_POST['account_service_id'];
		$service_id= $_POST['service_id'];
		$method= $_POST['method'];
		//
		switch($method)
		{
			default:
			{
				if (!empty($account_service_id))
				{// услуга уже подключена
					$account_id= $api->session->account['id'];
					$api->smarty->assign($api->exec('bl_billing.account_service.get', array('id' => $account_service_id, 'account_id' => $account_id)));
					// получаем параметры подключения к услуге (ip адрес, логин)
					$api->smarty->assign($api->exec('service_phone.account_params.get', array('account_id' => $account_id)));
				}
				else
				{// услуга еще не подключена
				}
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

	//
	static function stat($api)
	{
		$m= date('n');
		$y= date('Y');
		//
		$period= array();
		for ($i= 0; $i < 6; $i++)
		{
			$period[$i]= array(
				'period_from' => mktime(0, 0, 0, $m-$i, 1, $y),
				'period_to' => (mktime(0, 0, 0, $m-$i+1, 1, $y)-1)
			);
		}
		$api->smarty->assign('period', $period);
		//
		$period_from= $_POST['period_from']?$_POST['period_from']:$period[0]['period_from'];
		$period_to= $_POST['period_to']?$_POST['period_to']:$period[0]['period_to'];
		//
		$api->smarty->assign('period_from', $period_from);
		//
		$account_id= $api->session->account['id'];
		$api->smarty->assign('service_phone_session', $api->exec('service_phone.session.get',
			array('account_id' => $account_id,
			'period_from' => $period_from,
			'period_to' => $period_to
			))['session']);
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		//
		return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_stat.tpl'));
	}

}}

?>
