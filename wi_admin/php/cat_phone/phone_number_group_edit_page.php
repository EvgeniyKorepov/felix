<?php

namespace cat_phone{
class phone_number_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('CAT_PHONE.PHONE.GET');
		//
		$component= $_POST['component'];
		//
		if (!$component || $component == 'phone_number_table')
		{
			if ($_POST['phone_number_group']['id'])
				$api->smarty->assign($api->exec('cat_phone.phone_number.get', array('phone_number_group_id' => $_POST['phone_number_group']['id'])));
			if ($component) return array('html' => $api->smarty->fetch('cat_phone/phone_number_table.tpl'));
		}
		//
		$api->smarty->assign($api->exec('cat_phone.phone_number_group.get', $_POST['phone_number_group']));
		//
		return array('html' => $api->smarty->fetch('cat_phone/phone_number_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$phone_number_group_id= $_POST['phone_number_group']['id'];
		//
		$phone_number_group_id
			?$api->require_priv('CAT_PHONE.PHONE.SET')
			:$api->require_priv('CAT_PHONE.PHONE.NEW');
		//
		$result= $api->exec('cat_phone.phone_number_group.set', $_POST['phone_number_group']);
		if (!$phone_number_group_id) $phone_number_group_id= $result['phone_number_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('cat_phone.phone_number_group.get', array('id' => $phone_number_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_PHONE.PHONE.DEL');
		//
		return array('data' => $api->exec('cat_phone.phone_number_group.del', $_POST['phone_number_group']));
	}


}}

?>
