<?php

namespace cat_phone{
class phone_number_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_PHONE.PHONE.GET');
		//
		$api->smarty->assign($api->exec('cat_phone.phone_number.get', $_POST['phone_number']));
		$api->smarty->assign($api->exec('cat_phone.phone_number_group.get'));
		//
		return array('html' => $api->smarty->fetch('cat_phone/phone_number_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$phone_number_id= $_POST['phone_number']['id'];
		//
		$phone_number_id
			?$api->require_priv('CAT_PHONE.PHONE.SET')
			:$api->require_priv('CAT_PHONE.PHONE.NEW');
		//
		$result= $api->exec('cat_phone.phone_number.set', $_POST['phone_number']);
		if (!$phone_number_id) $phone_number_id= $result['phone_number']['id'];
		//
		return array('data' => array_replace($result, $api->exec('cat_phone.phone_number.get', array('id' => $phone_number_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_PHONE.PHONE.DEL');
		//
		return array('data' => $api->exec('cat_phone.phone_number.del', $_POST['phone_number']));
	}


}}

?>
