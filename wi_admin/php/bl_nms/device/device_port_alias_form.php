<?php

namespace bl_nms\device{
class device_port_alias_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.DEVICE_CTL.IF_ALIAS');
		//
		//
		return array('html' => $api->smarty->fetch('bl_nms/device/device_port_alias_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_NMS.DEVICE_CTL.IF_ALIAS');
		//
		// в целях безопасности, вычисляем OID для записи значения здесь (а не в JS)
		//
		$device_port= $_POST['device_port'];
		$device_id= $device_port['device_id'];
		$if_index= $device_port['if_index'];
		$if_alias= $device_port['if_alias'];
		//
		$device= $api->exec('bl_nms.device.get', array('id' => $device_id))['device'];
		if (!$device) return;
		//
		$sys_object_id= $device['sys_object_id'];
		if (!$sys_object_id) $sys_object_id= '.1.3.6.1.4.1';
		$oid_match= $api->exec('bl_nms.device.oid_match.get', array('sys_object_id' => $sys_object_id))['oid_match'];
		$oid= $oid_match['if_alias'].'.'.$if_index;
		$oid= str_replace('#', '', $oid);
		//
		$snmp_data= array(
			'id' => $device_id,
			'oid' => $oid,
			'value' => $if_alias,
			'value_type' => '4'
		);
		//
		return array('data' => $api->exec('bl_nms.device.snmp.set', $snmp_data));
	}

}}

?>
