<?php

namespace report_builder\report{
class report_view_page
{
	static function API_get($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		$report_id= $_POST['report']['id'];
		//
		$api->smarty->assign($api->exec('report_builder.report.get', $_POST['report']));
		$api->smarty->assign($api->exec('report_builder.report.exec', array('id' => $report_id, 'build_params_only' => '1')));
		$api->smarty->assign($api->get_priv(array('REPORT_BUILDER.REPORT.SET')));
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_view_page.tpl'));
	}

	static function API_build($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		$api->smarty->assign($api->exec('report_builder.report.exec', $_POST['report']));
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_data.tpl'));
	}

	static function API_export($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		$_POST['report']['limit_offset']= 0;
		$_POST['report']['limit_rows']= 0;
		//
		$api->smarty->assign($api->exec('report_builder.report.exec', $_POST['report']));
		//
		$text= $api->smarty->fetch('report_builder/report/report_export.tpl');
		$export= iconv('UTF-8//IGNORE', 'windows-1251//IGNORE', $text);
		//
		ob_clean();
		header('Content-Type: text/csv');
		header('Content-Disposition: inline; filename="report.csv"');
		print $export;
		//
		return;
	}

}}

?>
