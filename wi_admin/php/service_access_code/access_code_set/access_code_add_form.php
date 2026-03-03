<?php

namespace service_access_code\access_code_set{
class access_code_add_form
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('service_access_code/access_code_set/access_code_add_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.SET');
		//
		return array('data' => $api->exec('service_access_code.access_code_set.set', $_POST['access_code_set']));
	}

}}

?>
