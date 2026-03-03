<?php

namespace bl_oms\order_type{
class order_type_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.ORDER_TYPE.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		$api->smarty->assign($api->exec('bl_oms.order_type.get', $_POST['order_type']));
		$api->smarty->assign($api->exec('bl_oms.order_type_group.get'));
		if ($_POST['order_type']['id'])
			$api->smarty->assign($api->exec('bl_oms.order_type_task.get', array('order_type_id' => $_POST['order_type']['id'])));
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/order_type/order_type_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$order_type_id= $_POST['order_type']['id'];
		//
		$order_type_id
			?$api->require_priv('BL_OMS.TP.ORDER_TYPE.SET')
			:$api->require_priv('BL_OMS.TP.ORDER_TYPE.NEW');
		//
		$result= $api->exec('bl_oms.order_type.set', $_POST['order_type']);
		if (!$order_type_id) $order_type_id= $result['order_type']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.order_type.get', array('id' => $order_type_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.TP.ORDER_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_oms.order_type.del', $_POST['order_type']));
	}


}}

?>
