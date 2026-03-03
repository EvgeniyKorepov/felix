<?php

namespace service_ufanet{
class account_camera_add_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if ($_POST['update'] == '1') {
			$api->exec('service_ufanet.camera.update');
		}
		//
		$ufanet_config_id= $_POST['ufanet_config_id'];
		$api->smarty->assign($api->exec('service_ufanet.camera.get', ['ufanet_config_id' => $ufanet_config_id, 'sort' => 'address']));
		//
		return array('html' => $api->smarty->fetch('service_ufanet/account_service/account_camera_add_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.SET');
		//
		return array('data' => $api->exec('service_ufanet.account_camera.set', $_POST['account_camera']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.DEL');
		//
		return array('data' => $api->exec('service_ufanet.account_camera.del', $_POST['account_camera']));
	}
}}

?>
