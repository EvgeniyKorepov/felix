<?php
//
//	информация о подключенной услуге "Softline"
//
namespace service_softline{
class account_service
{
	static function API_get($api)
	{
		$account_id= $_POST['account_id'];
		$service_id= $_POST['service_id'];
		//
		$result= $api->exec('service_softline.account_service.info', array('account_id' => $account_id, 'service_id' => $service_id));
		$api->smarty->assign($result);
		$api->smarty->assign($api->exec('service_softline.account_params.get', array('account_id' => $account_id, 'product_code' => $product_code)));
		//
	}

	static function API_shipping_data($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_SERVICE.INFO');
		//
		$account_id= $_POST['account_id'];
		$product_code= $_POST['product_code'];
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('service_softline.account_service.info', array('account_id' => $account_id, 'product_code' => $product_code)));
		//
		return array('html' => $api->smarty->fetch('service_softline/account_service/shipping_data_form.tpl'));
	}


}}
?>
