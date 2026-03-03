<?php

namespace bl_oms\order{
class order_search_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		// получаем список загруженных модулей
		$api->smarty->assign($api->exec('module.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_search_form.tpl'));
	}

	static function API_search($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		$_POST['order_search']['limit_offset']= 0;
		$_POST['order_search']['limit_rows']= 10;
		$api->smarty->assign($api->exec('bl_oms.order.get', $_POST['order_search']));
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_search_result.tpl'));
	}

}}

?>
