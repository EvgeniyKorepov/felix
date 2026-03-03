<?php
//
//	управление услугой "Ufanet"
//
namespace service_ufanet{
class account_service_attach_form
{
	static function get($api)
	{
		$api->require_priv('BL_BILLING.ACCOUNT_PARAMS.GET');
		//
		$account_id= $_POST['account_id'];
		//
		$api->smarty->assign($api->exec('service_ufanet.account_params.get', array('account_id' => $account_id)));
		$account= $api->exec('bl_billing.account.get', array('id' => $account_id))['account'];
		$connection_id= $account['connection_id'];
		if ($connection_id) {
			$connection= $api->exec('cat_connection.connection.get', array('id' => $connection_id))['connection'];
			if ($connection['address']) {
				$building_id= $connection['address']['building_id'];
				if ($building_id) {
						$service_params= $api->exec('service_ufanet.service_params.get', array('service_id' => $_POST['service_id']))['service_params'];
						$ufanet_config_id= $service_params['ufanet_config_id'];
						if ($ufanet_config_id != '') {
							$api->smarty->assign($api->exec('service_ufanet.address_match.get', array(
								'building_id' => $building_id,
								'ufanet_config_id' => $ufanet_config_id
							)));
						}
				}
			}
		}
		//
		$api->smarty->assign($api->exec('service_ufanet.account_params.get', array('account_id' => $account_id)));
		$api->smarty->assign($api->exec('service_ufanet.service_params.get', array('service_id' => $_POST['service_id'])));
		$api->smarty->assign($api->exec('service_ufanet.settings.get', array('name' => 'phone_format')));
		//
		return array('html' => $api->smarty->fetch('service_ufanet/account_service/account_service_attach_form.tpl'));
	}

}}
?>
