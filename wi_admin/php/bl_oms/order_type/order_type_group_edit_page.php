<?php

namespace bl_oms\order_type{
class order_type_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.ORDER_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.order_type_group.get', $_POST['order_type_group']));
		$api->smarty->assign('order_type_group_', $api->exec('bl_oms.order_type_group.get')['order_type_group']);
		//
		return array('html' => $api->smarty->fetch('bl_oms/order_type/order_type_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$order_type_group_id= $_POST['order_type_group']['id'];
		//
		$order_type_group_id
			?$api->require_priv('BL_OMS.TP.ORDER_TYPE.SET')
			:$api->require_priv('BL_OMS.TP.ORDER_TYPE.NEW');
		//
		$result= $api->exec('bl_oms.order_type_group.set', $_POST['order_type_group']);
		if (!$order_type_group_id) $order_type_group_id= $result['order_type_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.order_type_group.get', array('id' => $order_type_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.TP.ORDER_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_oms.order_type_group.del', $_POST['order_type_group']));
	}


}}

?>
