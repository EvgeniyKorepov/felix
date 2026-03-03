<?php

namespace service_access_code\access_code_group{
class access_code_group_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('service_access_code.access_code_group.get'));
		//
		return array('html' => $api->smarty->fetch('service_access_code/access_code_group/access_code_group_catalog_form.tpl'));
	}

}}

?>
