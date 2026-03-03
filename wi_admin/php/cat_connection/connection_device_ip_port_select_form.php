<?php

namespace cat_connection{
class connection_device_ip_port_select_form
{
	static function API_get($api)
	{
		$params= array();
		if ($_POST['connection_address_building_id'])
		{
			$device= $api->exec('bl_nms.device.get', $_POST)['device'];
			$customer_connection= array();
			foreach ($device as &$d) {
				$device_= $api->exec('bl_nms.device.get', array('id' => $d['id']))['device'];
				{// получаем данные об абонентах, подключенных к данному оборудованию
					$customer_connection= $api->exec('cat_connection.connection.get',
						array('data_name' => 'sw_ip', 'data_value' => $device_['ip'], 'data_name2' => 'sw_port'))['connection'];
					foreach ($device_['port_config'] as &$c) {
						foreach ($customer_connection as $cc) {
							if ($cc['data2']['value'] == $c['number']) {
								$c['connection']= $cc;
							}
						}
					}
				}
				$d['port_config']= $device_['port_config'];
			}
			$api->smarty->assign('device', $device);
		}
		$api->smarty->assign($api->exec('bl_nms.settings.get', array('name' => array('port_usage'))));
		//
		return array('html' => $api->smarty->fetch('cat_connection/connection_device_ip_port_select_form.tpl'));
	}

}}

?>
