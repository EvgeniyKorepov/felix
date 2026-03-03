<?php

namespace bl_nms\device{
class device_port_config
{
	//
	static function API_get_add_form($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
//		$api->smarty->assign($api->exec('bl_nms.device.get', $_POST['device']));
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('port_usage'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/port_config/port_config_add_form.tpl'));
	}

	//
	static function API_get_port_number_edit_form($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/port_config/port_number_edit_form.tpl'));
	}

	static function API_add($api)
	{
		$api->require_priv('BL_NMS.DEVICE.SET');
		//
		$port_config_add= $_POST['port_config_add'];
		//
		// port_config: [{number: '1', if_index: '1', vlan: [], usage: 1}, ...]
		//
		$device= $api->exec('bl_nms.device.get', array('id' => $port_config_add['device_id']))['device'];
		$port_config= $device['port_config'];
		//
		$port_number= 0;
		//
		if (!is_array($port_config)) $port_config= [];
		else {
			foreach ($port_config as $c) {
				if (intval($c['number']) > $port_number) $port_number= intval($c['number']);
			}
		}
		//
		$sys_object_id= $device['sys_object_id'];
		if (!$sys_object_id)
		{
			$sys_object_id= '.1.3.6.1.4.1';
		}
		$oid_match= $api->exec('bl_nms.device.oid_match.get', array('sys_object_id' => $sys_object_id))['oid_match'];
		//
		for ($i= 0; $i < $port_config_add['port_count']; $i++) {
			$port_number+= 1;
			$if_index= $port_number;
			//
			if ($oid_match['__connection_if_index']) {
				$api->smarty->assign('port', $port_number);
				// вычисляем номера интерфейсов ("по умолчанию") для оборудования на основании номеров портов
				$if_index= $api->smarty->fetch('eval:'.$oid_match['__connection_if_index']);
			}
			//
			$row= array (
				'number' => $port_number,
				'if_index' => $if_index,
				'usage' => $port_config_add['port_usage']
			);
			array_push($port_config, $row);
		}
		//
		return array('data' => $api->exec('bl_nms.device.set', array('id' => $port_config_add['device_id'], 'port_config' => $port_config)));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.DEVICE.SET');
		//
		$port_index= $_POST['port_index'];
		$device= $api->exec('bl_nms.device.get', array('id' => $_POST['device_id']))['device'];
		$port_config= $device['port_config'];
		$port_config_= [];
		//
		if (!is_array($port_config)) $port_config= [];
		else {
			foreach ($port_config as $index => $c) {
				if (!in_array($index, $port_index)) {
					array_push($port_config_, $c);
				}
			}
		}
		//
		return array('data' => $api->exec('bl_nms.device.set', array('id' => $_POST['device_id'], 'port_config' => $port_config_)));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_NMS.DEVICE.SET');
		//
		return array('data' => $api->exec('bl_nms.device.set', $_POST['device']));
	}

}}

?>
