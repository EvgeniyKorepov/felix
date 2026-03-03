<?php

namespace bl_oms\work_order{
class work_order_search_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		// получаем список загруженных модулей
		$api->smarty->assign($api->exec('module.get'));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_oms/work_order/work_order_search_form.tpl'));
	}

	static function API_search($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		$_POST['work_order_search']['limit_offset']= 0;
		$_POST['work_order_search']['limit_rows']= 10;
		$api->smarty->assign($api->exec('bl_oms.work_order.get', $_POST['work_order_search']));
		//
		return array('html' => $api->smarty->fetch('bl_oms/work_order/work_order_search_result.tpl'));
	}

}}

?>
