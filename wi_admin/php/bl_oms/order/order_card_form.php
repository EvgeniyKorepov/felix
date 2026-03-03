<?php

namespace bl_oms\order{
class order_card_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		$order_id= $_POST['order']['id'];
		//
		if ($order_id)
		{
			$api->smarty->assign($api->exec('bl_oms.order.get', array('id' => $order_id)));
			$api->smarty->assign($api->exec('bl_oms.order_task.get', array('order_id' => $order_id)));
			$api->smarty->assign($api->exec('bl_oms.work_order.get', array('order_id' => $order_id, 'sort_desc' => '1')));
			$api->smarty->assign($api->exec('bl_oms.order_comment.get', array('order_id' => $order_id)));
			$api->smarty->assign($api->exec('bl_oms.settings.get', array('name' => 'order_contact_type')));
			$api->smarty->assign('admin_id', $api->admin_id);
			$api->smarty->assign($api->get_priv(array('BL_OMS.ORDER.NEW_CUSTOMER')));
			//
			$api->smarty->assign('win_id', $api->win_id());
		}
		return array('html' => $api->smarty->fetch('bl_oms/order/order_card_form.tpl'));
	}

	//
	static function API_add_customer($api)
	{
		$api->require_priv('BL_OMS.ORDER.NEW_CUSTOMER');

		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		$order_id= $_POST['order_id'];
		//
		if ($module['bl_billing'] && $order_id)
		{// создаем нового абонента по данным заявки
			$order= $api->exec('bl_oms.order.get', array('id' => $order_id))['order'];
			//
			$customer_id= $order['customer_id']-0;
			if (!$customer_id)
			{
				$params= array();
				$params['id']= '0';
				$params['customer_type']= $order['contact']['customer_type'];
				$params['data']= $order['contact']['data'];
				$params['name']= $order['contact']['name'];
				$params['rebuild_name']= '1';
				//
				$customer_id= $api->exec('bl_billing.customer.set', $params)['customer']['id'];
				$api->exec('bl_oms.order.set', array('id' => $order_id, 'customer_id' => $customer_id));
				$api->exec('cat_connection.connection.set',
					array(	'id' => '0',
							'customer_id' => $customer_id,
							'address_id' => $order['address_id'],
							'connection_status' => ($order['order_status_id']==2?1:0))); // OS_FIN_OK=      2,  // Заявка выполнена
				//
				foreach ($order['contact']['number'] as $n)
				{// добавляем контактную информацию
					$api->exec('bl_billing.customer_contact.set',
						array(	'id' => '0',
								'customer_id' => $customer_id,
								'customer_contact_type' => $n['order_contact_type'],
								'num' => $n['num'],
								'comment' => $n['comment']
						));
				}
			}
			//
			return array('data' => array('errno' => '0', 'customer_id' => $customer_id));
		}
	}

	//
	static function API_post_comment($api)
	{
		$api->require_priv('BL_OMS.ORDER.SET_COMMENT');
		//
		$order_id= $_POST['order_comment']['order_id'];
		//
		$result= $api->exec('bl_oms.order_comment.set', $_POST['order_comment']);
		$api->smarty->assign($api->exec('bl_oms.order_comment.get', array('order_id' => $order_id)));
		$api->smarty->assign('admin_id', $api->admin_id);
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_comment_block.tpl'), 'data' => $result);
	}

}}

?>
