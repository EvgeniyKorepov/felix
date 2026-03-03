<?php

namespace cat_connection{
class connection_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_CONNECTION.CONNECTION.GET');
		//
		$component= $_POST['component'];
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		if (!$component)
		{
			$api->smarty->assign($api->exec('cat_connection.connection.get', $_POST['connection']));
			//
			$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type', 'connection_status'))));
			//
			if ($module['cat_address'])
				$api->smarty->assign($api->exec('cat_address.settings.get', array('name' => 'address_type')));
		}
		if ((!$component || $component == 'inv_item') && $module['bl_inventory'])
		{
			$customer_id= $_POST['customer_id'];
			if (!$customer_id) $customer_id= $api->smarty->getTemplateVars('connection')['customer_id'];
			$location_type= '12'; // тип размещения ТМЦ - Абонент
			$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => 'sn_type')));
			$api->smarty->assign($api->exec('bl_inventory.inv_item.get', array('location_type' => $location_type, 'location_id' => $customer_id)));
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $customer_id)));
			//
			if ($component)
				return array('html' => $api->smarty->fetch('cat_connection/connection_inv_item_table.tpl'));
		}
		if ($component == 'connection_params')
		{
			$api->smarty->assign($api->exec('cat_connection.connection.get', $_POST['connection']));
			$api->smarty->assign($api->exec('cat_connection.settings.get', array('name' => array('connection_type'))));
			//
			return array('html' => $api->smarty->fetch('cat_connection/connection_params.tpl'));
		}
		if ($component == 'sw_port_used')
		{
			// возвращаем список занятых портов
			$sw_port_used= '';
			$a= array();
			$customer_connection= $api->exec('cat_connection.connection.get',
				array('data_name' => 'sw_ip', 'data_value' => $_POST['sw_ip'], 'data_name2' => 'sw_port'))['connection'];
			foreach ($customer_connection as $c) {
				$p= $c['data2']['value'];
				if ($p == '') continue;
//				if ($sw_port_used != '') $sw_port_used.= ', ';
//				$sw_port_used.= $p;
				array_push($a, $p-0);
			}
			sort($a, SORT_NUMERIC);
			//
			$n= count($a);
			for ($i= 0; $i < $n; $i++) {
				if (($a[$i] == '.' || $a[$i] + 1 == $a[$i+1]) && $a[$i+1]+1 == $a[$i+2]) {
					$a[$i+1]= '.';
				}
			}
			$p_= '';
			foreach ($a as $p) {
				if ($p == '.') {
					if ($p != $p_) $sw_port_used.= '-';
				}
				else {
					if ($sw_port_used != '' && $p_ != '.') $sw_port_used.= ', ';
					$sw_port_used.= $p;
				}
				//
				$p_= $p;
			}
			//
			return array('data' => array('errno' => 0, 'sw_port_used' => $sw_port_used));

		}

		//
		return array('html' => $api->smarty->fetch('cat_connection/connection_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$connection_id= $_POST['connection']['id'];
		//
		$connection_id
			?$api->require_priv('CAT_CONNECTION.CONNECTION.SET')
			:$api->require_priv('CAT_CONNECTION.CONNECTION.NEW');
		//
		return array('data' => $api->exec('cat_connection.connection.set', $_POST['connection']));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_CONNECTION.CONNECTION.DEL');
		//
		return array('data' => $api->exec('cat_connection.connection.del', $_POST['connection']));
	}

}}

?>
