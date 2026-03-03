<?php

namespace bl_admin\operation_history{
class operation_object_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_ADMIN.OPERATION_HISTORY.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.operation_history.get', $_POST['operation_history']));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_admin/operation_history/operation_object_form.tpl'));
	}

	static function API_select($api)
	{
//		$api->require_priv('BL_ADMIN.OPERATION_HISTORY.GET');
		//
		$_POST['operation_history']['result']= array('operation', 'operation_title', 'object_type_name', 'operation_admin');
		$api->smarty->assign($api->exec('bl_admin.operation_history.get', $_POST['operation_history']));
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_admin/operation_history/operation_history_table.tpl'));
	}


}}

?>
