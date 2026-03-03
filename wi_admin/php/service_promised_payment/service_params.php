<?php
//
//	параметры предоставления услуги "Обещанный патёж"
//
namespace service_promised_payment{
class service_params
{
	static function API_get($api)
	{
		$api->smarty->assign($api->exec('service_promised_payment.service_params.get', array('service_id' => $_POST['service']['id'])));
		$api->smarty->assign($api->exec('service_promised_payment.settings.get', array('name' => array('algo_max_sum', 'algo_nonpayment'))));
	}

}}
?>
