<?php

namespace report_builder\report{
class report_admin_form
{
	static function API_get($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.admin_group.get', array('tree' => '1')));
		$api->smarty->assign($api->exec('report_builder.report.get', array('id' => $_POST['report_id'])));
		$report_admin= $api->exec('report_builder.report_admin.get', array('report_id' => $_POST['report_id'], 'result' => ''))['report_admin'];
		$admin_used= array();
		foreach ($report_admin as $ra) {
			$admin_used[$ra['admin_id']]= '1';
		}
		$api->smarty->assign('admin_used', $admin_used);
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_admin_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.SET');
		//
		$report_id= $_POST['report_id'];
		$admin_list= explode(' ', $_POST['admin_list']);
		//
		$result= $api->exec('report_builder.report_admin.set', array('report_id' => $report_id, 'admin' => $admin_list));
		//
		return array('data' => $result);
	}



}}

?>
