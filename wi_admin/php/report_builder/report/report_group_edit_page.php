<?php

namespace report_builder\report{
class report_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		$api->smarty->assign($api->exec('report_builder.report_group.get', $_POST['report_group']));
		$api->smarty->assign('report_group_', $api->exec('report_builder.report_group.get')['report_group']);
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$report_group_id= $_POST['report_group']['id'];
		//
		$report_group_id
			?$api->require_priv('REPORT_BUILDER.REPORT.SET')
			:$api->require_priv('REPORT_BUILDER.REPORT.NEW');
		//
		$result= $api->exec('report_builder.report_group.set', $_POST['report_group']);
		if (!$report_group_id) $report_group_id= $result['report_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('report_builder.report_group.get', array('id' => $report_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.DEL');
		//
		return array('data' => $api->exec('report_builder.report_group.del', $_POST['report_group']));
	}


}}

?>
