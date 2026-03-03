<?php


namespace service_softline{
class service
{
	const MODULE_NAME= 'service_softline';
	//
	static function attach($api)
	{
		$service_id= $_POST['service_id'];
		$tariff_id= $api->session->account['account_tariff']['tariff']['id'];
		$method= $_POST['method'];
		$account_id= $api->session->account['id'];
		//
		switch($method)
		{
			case 'attach': // переопределяем метод 'attach'
			{
				$options= array();
				if ($_POST['phone']) $options['phone']= $_POST['phone'];
				if ($_POST['email']) $options['email']= $_POST['email'];
				//
				$account_service_id= $api->exec('bl_billing.account_service.attach',
					array('account_id' => $account_id, 'service_id' => $service_id,	'tariff_id' => $tariff_id, 'options' => $options))['account_service']['id'];
				$_POST['account_service_id']= $account_service_id;
				//$api->smarty->assign('account_service_id', $account_service_id);
				//
				$api->smarty->assign('service_attach', '1');
				//
				$service= $api->exec('bl_billing.service.get', array('id' => $service_id));
				$api->smarty->assign('attached_service', $service['service']);
				//
				$api->session->reload(); // перезагружаем данные сессии
				//
				return array('action_id' => '.account.service.info'); //
			}
			case 'cancel':
			{
				return;
			}
			default:
			{
				$api->smarty->assign($api->exec('service_softline.settings.get', array('name' => 'phone_format')));
				$service_params= $api->exec('service_softline.service_params.get', array('service_id' => $service_id))['service_params'];
				$api->smarty->assign('service_params', $service_params);
				$product_code= $service_params['product_code'];
				$api->smarty->assign($api->exec('service_softline.account_params.get', array('account_id' => $account_id, 'product_code' => $product_code)));
				//
				return;
			}
			//
		}
		//
		return;
	}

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
					//$api->smarty->assign($api->exec('service_softline.account_params.get', array('account_id' => $account_id)));
					$api->smarty->assign('service_status', 'attached');
					// получаем product_code для подключенной услуги
					$service_params= $api->exec('service_softline.service_params.get', array('service_id' => $service_id))['service_params'];
					$api->smarty->assign('service_params', $service_params);
					$product_code= $service_params['product_code'];
					if ($product_code)
					{
						// получаем список ключей
						$api->smarty->assign($api->exec('service_softline.account_service.info', array('account_id' => $account_id, 'product_code' => $product_code)));
						// параметры регистрации
						$api->smarty->assign($api->exec('service_softline.account_params.get', array('account_id' => $account_id, 'product_code' => $product_code)));
					}
				}
				else
				{// услуга еще не подключена
				}
				// получаем параметры подключенного тарифного плана
				$api->smarty->assign($api->exec('bl_billing.tariff.get', array('id' => $api->session->account['account_tariff']['tariff']['id'])));
				//
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
				//
				//
				return array('html' => $api->smarty->fetch(self::MODULE_NAME.'/service_info.tpl'));
			}
		}
	}

}}

?>
