<?php

namespace service_access_code\access_code_group{
class access_code_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.GET');
		//
		$access_code_group_id= $_POST['access_code_group']['id'];
		//
		if ($access_code_group_id) {
			$api->smarty->assign($api->exec('service_access_code.access_code_group.get', array('id' => $access_code_group_id)));
			$api->smarty->assign($api->exec('service_access_code.access_code_set.get', array('group_id' => $access_code_group_id)));
			$api->smarty->assign($api->exec('service_access_code.access_code_entry.get', array('group_id' => $access_code_group_id, 'get_stat' => '1')));
		}
		//
		return array('html' => $api->smarty->fetch('service_access_code/access_code_group/access_code_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$access_code_group_id= $_POST['access_code_group']['id'];
		//
		$customer_group_id
			?$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.SET')
			:$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.NEW');
		//
		$result= $api->exec('service_access_code.access_code_group.set', $_POST['access_code_group']);
		if (!$access_code_group_id) $access_code_group_id= $result['access_code_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('service_access_code.access_code_group.get', array('id' => $access_code_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('SERVICE_ACCESS_CODE.ACCESS_CODE_GROUP.DEL');
		//
		return array('data' => $api->exec('service_access_code.access_code_group.del', $_POST['access_code_group']));
	}

}}

?>
