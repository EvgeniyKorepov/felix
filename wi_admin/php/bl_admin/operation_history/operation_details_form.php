<?php

namespace bl_admin\operation_history{
class operation_details_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_ADMIN.OPERATION_HISTORY.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.operation_history.get', $_POST['operation']));
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('initiator_type', 'module'))));
		//
		return array('html' => $api->smarty->fetch('bl_admin/operation_history/operation_details_form.tpl'));
	}


}}

?>
