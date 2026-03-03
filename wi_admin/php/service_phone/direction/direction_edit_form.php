<?php

namespace service_phone\direction{
class direction_edit_form
{
	static function API_get($api)
	{
//		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('service_phone.direction.get', $_POST['direction']));
		$api->smarty->assign($api->exec('service_phone.zone.get'));
		//
		return array('html' => $api->smarty->fetch('service_phone/direction/direction_edit_form.tpl'));
	}

	static function API_set($api)
	{
//		$api->require_priv('BL_BILLING.BILLING_SCHEME.DEL');
		//
		return array('data' => $api->exec('service_phone.direction.set', $_POST['direction']));
	}

	static function API_del($api)
	{
//		$api->require_priv('BL_BILLING.BILLING_SCHEME.DEL');
		//
		return array('data' => $api->exec('service_phone.direction.del', $_POST['direction']));
	}
}}

?>
