<?php

namespace bl_nms\device{
class device_port_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE.GET');
		//
		$connection= $_POST['connection'];
		//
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
			//
			$api->smarty->assign('module', $module);
		}
		//
		if ($connection)
		{
			if ($connection['device_id'] && $connection['if_index']) {
				// карточка порта открыта из карточки оборудования
				$_POST['device']['id']= $connection['device_id'];
			}
			else {
				// карточка порта открыта из карточки абонента
				// получаем ip оборудования и номер порта из параметров подключения абонента
				if ($connection['data']['sw_ip'] == '' || $connection['data']['sw_ip'] == '0.0.0.0') return;
				if ($connection['data']['sw_port'] == '' || $connection['data']['sw_port'] == '0') return;
				//
				$_POST['device']['ip']= $connection['data']['sw_ip'];
			}
		}
		//
		$device= $api->exec('bl_nms.device.get', $_POST['device'])['device'];
		if (!$device) return;
		$api->smarty->assign('device', $device);
		$settings= $api->exec('bl_nms.settings.get', array('name' => array('sensor_state')));
		$api->smarty->assign($settings);
		//$api->smarty->assign($api->exec('bl_nms.device_sensor.get', array('device_id' => $device['id'])));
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
		unset($connection_if_index);
		//
		if ($connection['if_index']) {
			$connection_if_index= $connection['if_index'];
		}
		else {
			$api->smarty->assign('port', $connection['data']['sw_port']);
			$connection_if_index= $connection['data']['sw_port'];
			if ($oid_match['__connection_if_index']) {
				$connection_if_index= $api->smarty->fetch('eval:'.$oid_match['__connection_if_index']);
			}
		}
		if (!isset($connection_if_index)) return;
		//
		//
		$snmp_profile= $api->exec('bl_nms.snmp_profile.get', array('id' => $device['snmp_profile_id']))['snmp_profile'];
		//
		$data= array(
			'oid_match' => $oid_match,
			'settings' => $settings,
			'snmp_profile' => $snmp_profile,
			'connection_if_index' => $connection_if_index,
			'errno' => '0'
		);
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_port_form.tpl'), 'data' => $data);
		//
	}

	static function API_cable_diag($api)
	{
		$api->require_priv('BL_NMS.DEVICE_CTL.CABLE_DIAG');
		//
		// в целях безопасности, вычисляем OID для записи значения здесь (а не в JS)
		//
		$device_id= $_POST['device_id'];
		$if_index= $_POST['if_index'];
		//
		$device= $api->exec('bl_nms.device.get', array('id' => $device_id))['device'];
		if (!$device) return;
		//
		$sys_object_id= $device['sys_object_id'];
		if (!$sys_object_id) $sys_object_id= '.1.3.6.1.4.1';
		$oid_match= $api->exec('bl_nms.device.oid_match.get', array('sys_object_id' => $sys_object_id))['oid_match'];
		//
		$html= '';
		$cable_diag= $oid_match['__cable_diag'];
		if ($cable_diag) {
			// запуск диагностики кабеля
			$action= $cable_diag['action'];
			if ($action) {
				$oid= $action['oid'];
				$oid= str_replace('@', $if_index, $oid); // подставляем номер интерфейса
				$value= $action['value'];
				$type= $action['type'];
				if (!isset($type)) $type= '2'; // ASN_INTEGER "по умолчанию"
				$api->exec('bl_nms.device.snmp.set', array('id' => $device_id, 'oid' => $oid, 'value' => $value, 'value_type' => $type));

				// ждем окончания процесса диагностики
				$status= $cable_diag['status'];
				if ($status) {
					$oid= $status['oid'];
					$not_ready= $status['not_ready'];
					$ready= $status['ready'];
					$usleep= $status['usleep'];
					//
					if ($oid) $oid= str_replace('@', $if_index, $oid); // подставляем номер интерфейса
					$cable_diag_ready= false;
					$n_limit= 200; // 20 sec
					//
					if ($usleep) usleep($usleep);
					//
					if ($oid)
						do {
							$oid_data= $api->exec('bl_nms.device.snmp.get', array('id' => $device_id, 'oid' => $oid))['oid_data'];
							$v= $oid_data[$oid];
							if (!isset($v)) break;
							if (isset($not_ready)) {
								if ($v != $not_ready) break;
							}
							if (isset($ready)) {
								if ($v == $ready) break;
							}
							if (--$n <= 0) break;
							usleep(100000);
						} while (!$cable_diag_ready);
				}

				// получаем результаты диагностики
				$const= $cable_diag['const'];
				$data= array();
				if ($const) $data= $const;
				//
				$result= $cable_diag['result'];
				if ($result) {
					$oid_to_name= array();
					$oid_str= '';
					foreach ($result as $name => $oid) {
						$oid= str_replace('@', $if_index, $oid); // подставляем номер интерфейса
						$oid_to_name[$oid]= $name;
						$oid_str.= (($oid_str == '')?'':' ').$oid;
					}
					$oid_data= $api->exec('bl_nms.device.snmp.get', array('id' => $device_id, 'oid' => $oid_str))['oid_data'];
					foreach ($oid_data as $oid => $value) {
						$name= $oid_to_name[$oid];
						if ($name) {
							if (is_array($value)) {
								$value= implode('', array_map('chr', $value));
							}
							$data[$name]= $value;
						}
					}
				}

				// формируем результирующий HTML по шаблону
				$html_tmpl= $cable_diag['html'];
				if ($html_tmpl) {
					$api->smarty->clearAllAssign();
					$api->smarty->assign($data);
					$html= $api->smarty->fetch('string:'.$html_tmpl);
				}
			}
			//
		}
		//
		return array('html' => $html);
	}

}}

?>
