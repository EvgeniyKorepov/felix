<?php

namespace report_builder\report{
class report_column_form
{
	static function API_get($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		@$report_column_index= $_POST['report_column_index'];
		@$report_id= $_POST['report_id'];
		//
		$report_column= array();
		if ($report_column_index != '' && $report_id) {
			$columns= $api->exec('report_builder.report.get', array('id' => $report_id))['report']['columns'];
			$report_column= $columns['columns'][$report_column_index];
		}
		//
		$api->smarty->assign('report_column', $report_column);
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_column_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.SET');
		//
		@$report_column_index= $_POST['report_column_index'];
		@$report_id= $_POST['report_id'];
		@$report_column= $_POST['report_column'];
		@$report_column_remove= $_POST['report_column_remove'];
		//
		if ($report_id && $report_column) {
			$columns= $api->exec('report_builder.report.get', array('id' => $report_id))['report']['columns'];
			//
			if ($report_column_remove == '1' && $report_column_index != '') {
				array_splice($columns['columns'], $report_column_index, 1);
			}
			else if ($report_column_index != '') {
				$columns['columns'][$report_column_index]= $report_column;
			}
			else {
				if (empty($columns)) $columns['columns']= [];
				$columns['columns'][]= $report_column;
			}
			//
			$api->exec('report_builder.report.set', array('id' => $report_id, 'columns' => $columns));
			//
		}
		//
		return array('data' => array('errno' => '0'));
	}

}}

?>
