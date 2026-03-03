<?php

namespace service_access_code\access_code_set{
class access_code_set_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$access_code_set_id= $_POST['access_code_set']['id'];
		$api->smarty->assign($api->exec('service_access_code.access_code_set.get', $_POST['access_code_set']));
		if ($access_code_set_id) {
			$api->smarty->assign($api->exec('service_access_code.access_code_entry.get', array('set_id' => $access_code_set_id)));
		}
		//
		return array('html' => $api->smarty->fetch('service_access_code/access_code_set/access_code_set_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.SET');
		//
		return array('data' => $api->exec('service_access_code.access_code_set.set', $_POST['access_code_set']));
	}

	static function API_del($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.DEL');
		//
		return array('data' => $api->exec('service_access_code.access_code_set.del', $_POST['access_code_set']));
	}

	static function API_del_entry($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.DEL');
		//
		return array('data' => $api->exec('service_access_code.access_code_entry.del', $_POST['access_code_entry']));
	}

}}

?>
