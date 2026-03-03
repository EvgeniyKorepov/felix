<?php

namespace bl_oms\work_order{
class work_order_card_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.WORK_ORDER.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.work_order.get', $_POST['work_order']));
		if ($_POST['work_order']['id'])
		{
			$api->smarty->assign($api->exec('bl_oms.work_order_task.get', array('work_order_id' => $_POST['work_order']['id'])));
			$api->smarty->assign($api->exec('bl_oms.work_order_material.get', array('work_order_id' => $_POST['work_order']['id'], 'full_list' => '1')));
		}
		$order_id= $api->smarty->getTemplateVars('work_order')['order_id'];
		if ($order_id) $api->smarty->assign($api->exec('bl_oms.order.get', array('id' => $order_id)));
		$api->smarty->assign($api->exec('bl_oms.settings.get', array('name' => 'order_contact_type')));
		//
//		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_oms/work_order/work_order_card_form.tpl'));
	}

	static function API_set($api)
	{
		$work_order_id= $_POST['work_order']['id'];
		//
		$api->require_priv('BL_OMS.WORK_ORDER.SET_TASK');
		//
		return array('data' => $api->exec('bl_oms.work_order.set', $_POST['work_order']));
	}


}}

?>
