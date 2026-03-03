<?php

namespace bl_admin{
class admin_session
{
	static function API_get($api)
	{
		$params= $_POST['admin_session'];
		$params['uid']= $api->session_uid;
		return array('data' => $api->exec('bl_admin.admin_session.get', $params));
	}
}}

?>
