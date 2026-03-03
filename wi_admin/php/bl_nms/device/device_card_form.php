<?php

namespace bl_nms\device{
class device_card_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$component= $_POST['component'];
		//
		if (!$component)
		{
			$module= array();
			{// получаем список загруженных модулей
				$module= $api->exec('module.get')['module'];
				//
				if (!$module['cat_connection']) // справочник подключений не загружен в данном демоне
				{// проверяем что модуль доступен удаленно (из другого демона)
					$method= $api->exec('method.check', array('name' => array('cat_connection.*')))['method'];
					if ($method['cat_connection.*']) $module['cat_connection']= 1;
				}
				if (!$module['cat_address']) // справочник адресов не загружен в данном демоне
				{// проверяем что модуль доступен удаленно (из другого демона)
					$method= $api->exec('method.check', array('name' => array('cat_address.*')))['method'];
					if ($method['cat_address.*']) $module['cat_address']= 1;
				}
				if (!$module['bl_inventory']) // учет оборудования не загружен в данном демоне
				{// проверяем что модуль доступен удаленно (из другого демона)
					$method= $api->exec('method.check', array('name' => array('bl_inventory.*')))['method'];
					if ($method['bl_inventory.*']) $module['bl_inventory']= 1;
				}
				//
				$api->smarty->assign('module', $module);
			}

			$connection= $_POST['connection'];
			if ($connection)
			{// получаем ip оборудования из параметров подключения абонента
				if ($connection['data']['sw_ip'] == '' || $connection['data']['sw_ip'] == '0.0.0.0') return;
				$_POST['device']['ip']= $connection['data']['sw_ip'];
			}
			//
			$device= $api->exec('bl_nms.device.get', $_POST['device'])['device'];
			if (!$device) return;
			$api->smarty->assign('device', $device);
			$settings= $api->exec('bl_nms.settings.get', array('name' => array('sensor_state', 'port_usage', 'port_config')));
			$api->smarty->assign($settings);
			$api->smarty->assign($api->exec('bl_nms.device_sensor.get', array('device_id' => $device['id'])));
			//
			$sys_object_id= $device['sys_object_id'];
			if (!$sys_object_id)
			{
				//$ip= $device['ip'];
				//$snmp_profile_id= $device['snmp_profile_id'];
				$sys_object_id= '.1.3.6.1.4.1';
			}
			$oid_match= $api->exec('bl_nms.device.oid_match.get', array('sys_object_id' => $sys_object_id))['oid_match'];
			$api->smarty->assign('oid_match', $oid_match);
			//
			$snmp_profile= $api->exec('bl_nms.snmp_profile.get', array('id' => $device['snmp_profile_id']))['snmp_profile'];
			//
			$customer_connection= array();
			if ($module['cat_connection'])
			{// получаем данные об абонентах, подключенных к данному оборудованию
				$customer_connection= $api->exec('cat_connection.connection.get',
					array('data_name' => 'sw_ip', 'data_value' => $device['ip'], 'data_name2' => 'sw_port'))['connection'];
				// вычисляем номера интерфейсов для оборудования на основании номеров портов
				if ($customer_connection && $oid_match['__connection_if_index'])
				foreach ($customer_connection as &$cc) {
					$api->smarty->assign('port', $cc['data2']['value']);
					$cc['connection_if_index']= $api->smarty->fetch('eval:'.$oid_match['__connection_if_index']);
				}
				//connection_if_index
			}
			if ($module['cat_address'])
			{
				$settings['address_type']= $api->exec('cat_address.settings.get', array('name' => array('address_type')))['address_type'];
			}
			// получаем данные об усройствах, подключенных к данному оборудованию
			$device_link= $api->exec('bl_nms.link.get', array('device_id' => $device['id']))['link'];
			//
			$data= array(
				'oid_match' => $oid_match,
				'settings' => $settings,
				'snmp_profile' => $snmp_profile,
				'customer_connection' => $customer_connection,
				'device_link' => $device_link,
				'building_id' => $device['address']['building_id'],
				'errno' => '0'
			);
			//
			$api->smarty->assign('win_id', $api->win_id());
		}
		else if ($component == 'device_sensor')
		{
			$api->smarty->assign($api->exec('bl_nms.device.get', array('id' => $_POST['device']['id'], 'result' => 'device')));
			$api->smarty->assign($api->exec('bl_nms.device_sensor.get', array('device_id' => $_POST['device']['id'])));
			$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('sensor_state'))));
			return array('html' => $api->smarty->fetch('bl_nms/device/device_sensor_table.tpl'));
		}
		else if ($component == 'port_config')
		{
			$api->smarty->assign($api->exec('bl_nms.device.get', array('id' => $_POST['device']['id'], 'result' => 'device')));
			//
			$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('port_usage'))));
			return array('html' => $api->smarty->fetch('bl_nms/device/port_config/port_config_table.tpl'));
		}
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_card_form.tpl'), 'data' => $data);
	}

}}

?>
