<?php

namespace bl_oms\order_type{
class order_type_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.ORDER_TYPE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_oms.order_type.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/order_type/order_type_catalog_form.tpl'));
	}


}}

?>
