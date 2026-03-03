<?php

namespace pon_manager{
class onu_edit_descr_form
{
	static function API_get($api)
	{
		$api->require_priv('PON_MANAGER.ONU.SET/DESCR');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$params= $_POST['onu'];
		$params['result']= 'descr';
		$params['pon_device_model_id']= $_POST['pon_device_model_id'];
		//
		$api->smarty->assign($api->exec('pon_manager.onu.get', $params));
		$api->smarty->append('onu', array('pon_device_id' => $params['pon_device_id']), true);
		$api->smarty->append('onu', array('onu_index' => $params['onu_index']), true);
		$api->smarty->append('onu', array('description' => $params['description']), true);
		//
		return array('html' => $api->smarty->fetch('pon_manager/onu_edit_descr_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('PON_MANAGER.ONU.SET/DESCR');
		//
		return array('data' => $api->exec('pon_manager.onu.set', $_POST['onu']));
	}

}}

?>
