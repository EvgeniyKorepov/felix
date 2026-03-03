<?php

namespace bl_fiber\node{
class customer_connection_search_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		// получаем список загруженных модулей
		$api->smarty->assign($api->exec('module.get'));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/node/customer_connection_search_form.tpl'));
	}

	static function API_search($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		$_POST['customer_search']['limit_offset']= 0;
		$_POST['customer_search']['limit_rows']= 10;
		$api->smarty->assign('limit_rows', $_POST['customer_search']['limit_rows']);
		$api->smarty->assign($api->exec('bl_billing.account.get', $_POST['customer_search']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('account_type'))));
		//
		if ($module['cat_connection'])
			$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_fiber/node/customer_connection_search_result.tpl'));
	}

}}

?>
