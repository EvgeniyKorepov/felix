<?php

namespace service_phone{
class phone_select_form
{
	static function API_get($api)
	{
		$component= $_POST['component'];
		//
		$phone_number_group_id= $_POST['phone_number']['phone_number_group_id'];
		if (!$component)
		{
			$phone_number_group= $api->exec('cat_phone.phone_number_group.get');
			if (!$phone_number_group_id && $phone_number_group['phone_number_group'][0])
			{
				$phone_number_group_id= $phone_number_group['phone_number_group'][0]['id'];
				$api->smarty->assign('phone_number_group_id', $phone_number_group_id);
			}
			$api->smarty->assign($phone_number_group);
		}
		//
		if (!$component || $component == 'phone_number_table')
		{
			if ($phone_number_group_id)
				$api->smarty->assign($api->exec('cat_phone.phone_number.get', array('phone_number_group_id' => $phone_number_group_id)));
			if ($component) return array('html' => $api->smarty->fetch('service_phone/account_params/phone_number_table.tpl'));
		}
		//
		return array('html' => $api->smarty->fetch('service_phone/account_params/phone_select_form.tpl'));
	}

	static function API_get_phone($api)
	{
//		$subnet_id= $_POST['subnet_id'];
		//
//		return array('data' => $api->exec('cat_subnet.registered_phone.get', array('phone' => '0', 'subnet_id' => $subnet_id)));
	}

}}

?>
