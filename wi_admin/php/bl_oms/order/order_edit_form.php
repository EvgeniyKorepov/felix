<?php

namespace bl_oms\order{
class order_edit_form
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
		if ($_POST['order']['id'] == '') {$_POST['order']['id']= '0';}
		//
		$api->smarty->assign($api->exec('bl_oms.order.get', $_POST['order']));
		$api->smarty->assign($api->exec('bl_oms.order_type.get', array('tree' => '1')));
		if ($_POST['order']['id']) $api->smarty->assign($api->exec('bl_oms.order_task.get', array('order_id' => $_POST['order']['id'], 'result' => 'order_task')));
		$api->smarty->assign($api->exec('bl_oms.worker.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('bl_oms.order_status.get'));
		$api->smarty->assign($api->exec('bl_oms.order_ad.get'));
		$api->smarty->assign($api->exec('bl_oms.settings.get', array('name' => array('order_contact_type', 'customer_type'))));
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1')));
		$api->smarty->assign('admin_id', $api->admin_id);
		//
		if ($module['bl_billing'] && $_POST['order']['id'] == '0' && $_POST['order']['customer_id'])
		{// добавляем контактную информацию в заявку из данных подключенного абонента
			$customer_id= $_POST['order']['customer_id'];
			$customer= $api->exec('bl_billing.customer.get', array('id' => $customer_id))['customer'];
			//
			if ($customer)
			{
				$order= $api->smarty->getTemplateVars('order');
				$order['contact']['customer_type']= $customer['customer_type'];
				$order['contact']['data']= $customer['data'];
				$order['contact']['name']= $customer['name'];
				//
				$customer_contact= $api->exec('bl_billing.customer_contact.get', array('customer_id' => $customer_id))['customer_contact'];
				if ($customer_contact)
				{
					$order['contact']['number']= array();
					foreach ($customer_contact as $cc)
					{
						if ($cc['customer_contact_type'] != 11) continue; // добавляем только телефоны
						$num= str_replace("\r\n", ' | ', str_replace("\r\n\r\n", "\r\n", trim($cc['num'])));
						array_push($order['contact']['number'],
							array('order_contact_type' => $cc['customer_contact_type'], 'num' => $num, 'comment' => $cc['comment']));
					}
				}
				//
				// добавляем номер ЛС в комментарий к заявке
				$personal_account= $api->exec('bl_billing.personal_account.get', array('customer_id' => $customer_id))['personal_account'];
				$order_descr= '';
				if ($personal_account)
				{
					foreach ($personal_account as $pa)
					{
						if ($order_descr) $order_descr.= ', ';
						$order_descr.= $pa['num'];
					}
				}
				$order['descr']= $order_descr;
				//
				//
				$api->smarty->assign('order', $order);
			}
		}
		//
		if ($module['cat_address'])
			$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => array('address_type'))));
		//
		$customer_id= $api->smarty->getTemplateVars('order')['customer_id'];
		if ($customer_id && $module['cat_connection'])
			$api->smarty->assign($api->exec('cat_connection.connection.get', array('customer_id' => $customer_id)));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/order_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$order_id= $_POST['order']['id'];
		//
		$order_id
			?$api->require_priv('BL_OMS.ORDER.SET')
			:$api->require_priv('BL_OMS.ORDER.NEW');
		//
		$_POST['order']['admin_id']= $api->admin_id;
		return array('data' => $api->exec('bl_oms.order.set', $_POST['order']));
	}

	static function API_check_duplicates($api)
	{
		$api->require_priv('BL_OMS.ORDER.NEW');
		//
		$address_building_id= $_POST['order']['address']['building_id'];
		$address_number= $_POST['order']['address']['number'];
		if ($address_building_id)
		{
			return array('data' => $api->exec('bl_oms.order.get', array('address_building_id' => $address_building_id, 'address_number' => $address_number)));
		}
		else
		{
			return array('data' => array('errno' => '0'));
		}
	}


}}

?>
