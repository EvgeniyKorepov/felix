<?php

namespace bl_billing\settings{
class payment_type_edit
{
	static function get($api, $oper)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		$data2= array();
		$data= $api->exec('bl_billing.payment_type.get', array('oper' => $oper, 'id' =>  $_POST['settings']['id']))['payment_type'];
		if (!$_POST['settings']['id'])
		{
			foreach($data as $d)
			{
				if (is_array($d)) {
					if ($d['flags']) {$d['active']= '1'; if ($d['flags'] == 2) {$d['default']= '1';}}
					$data2[$d['id']]= $d;
				}
			}
			if ($data2 && $oper > 0) ksort($data2); else krsort($data2);
			$api->smarty->append('settings', array('data' => $data2), true);
			//
		}
		else
		{
			if ($data['flags']) {$data['active']= '1'; if ($data['flags'] == 2) {$data['default']= '1';}}
			$api->smarty->append('settings', array('data' => $data), true);
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/settings/settings_edit.tpl'));
	}

	static function set($api, $oper)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['delete'] == '1') {
			$payment_type_id= $_POST['settings']['id'];
			if ($payment_type_id)
				return array('data' => $api->exec('bl_billing.payment_type.del', array('id' => $payment_type_id)));
		}
		else {
			$data= $_POST['settings']['data'];
			$data['oper']= $oper;
			$data['flags']= $data['default']?2:($data['active']?1:0);
			//
			return array('data' => $api->exec('bl_billing.payment_type.set', $data));
		}
	}


	static function API_get_pay_in($api)
	{
		return self::get($api, '1');
	}

	static function API_set_pay_in($api)
	{
		return self::set($api, '1');
	}

	static function API_get_pay_out($api)
	{
		return self::get($api, '-1');
	}

	static function API_set_pay_out($api)
	{
		return self::set($api, '-1');
	}

}}

?>
