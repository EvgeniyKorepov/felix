<?php

namespace bl_billing\customer_data{
class autofill
{
	static function API_org_by_inn($api)
	{
		// Автозаполнение реквизитов организации (или ИП) по ИНН
		//
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$data= [];
		$inn= $_POST['inn'];
		$settings= $api->exec('bl_billing.settings.get', array('name' => 'autofill', 'id' => '1'))['autofill'];
		//
		if ($settings) {
			if ($settings['autofill_service'] == 'dadata') {
				//
				$token= $settings['api_key'];
				$secret= $settings['secret_key'];
				//
				if ($token != '' && $secret != '') {
					$context = stream_context_create(array(
						'http' => array(
						'method' => 'POST',
						'header' =>
							'Content-Type: application/json'.PHP_EOL.
							'Accept: application/json'.PHP_EOL.
							'Authorization: Token '.$token.PHP_EOL.
							'X-Secret: '.$secret.PHP_EOL,
						'content' => json_encode( ["query" => "{$inn}"], JSON_UNESCAPED_UNICODE))));
					$url= 'http://suggestions.dadata.ru/suggestions/api/4_1/rs/findById/party';
					//
					$data= json_decode(file_get_contents($url, false, $context), true);
				}
			}
		}
		//
		$data['errno']= '0';
		//
		return array('data' => $data);
	}

	static function API_bank_by_bik($api)
	{
		// Автозаполнение данных банка по БИК
		//
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		$data= [];
		$bik= $_POST['bik'];
		$settings= $api->exec('bl_billing.settings.get', array('name' => 'autofill', 'id' => '2'))['autofill'];
		//
		if ($settings) {
			if ($settings['autofill_service'] == 'dadata') {
				//
				$token= $settings['api_key'];
				$secret= $settings['secret_key'];
				//
				if ($token != '' && $secret != '') {
					$context = stream_context_create(array(
						'http' => array(
						'method' => 'POST',
						'header' =>
							'Content-Type: application/json'.PHP_EOL.
							'Accept: application/json'.PHP_EOL.
							'Authorization: Token '.$token.PHP_EOL.
							'X-Secret: '.$secret.PHP_EOL,
						'content' => json_encode( ["query" => "{$bik}"], JSON_UNESCAPED_UNICODE))));
					$url= 'http://suggestions.dadata.ru/suggestions/api/4_1/rs/findById/bank';
					//
					$data= json_decode(file_get_contents($url, false, $context), true);
				}
			}
		}
		//
		$data['errno']= '0';
		//
		return array('data' => $data);
	}

}}

?>
