<?php

namespace report_builder\report{
class report_param_form
{
	static function API_get($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		@$report_param_index= $_POST['report_param_index'];
		@$report_id= $_POST['report_id'];
		@$control_type= $_POST['control_type'];
		//
		$report_param= array();
		if ($report_param_index != '' && $report_id) {
			$params= $api->exec('report_builder.report.get', array('id' => $report_id))['report']['params'];
			$report_param= $params['params'][$report_param_index];
		}
		//
		if ($control_type != '') {
			$report_param['control_type']= $control_type;
		}
		//
		if ($report_param_index != '') {
			$api->smarty->assign($api->exec('report_builder.report.exec',
				array('id' => $report_id, 'build_params_only' => '1', 'param_index' => $report_param_index)));
		}
		//
		$api->smarty->assign('report_param', $report_param);
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_param_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.SET');
		//
		@$report_param_index= $_POST['report_param_index'];
		@$report_id= $_POST['report_id'];
		@$report_param= $_POST['report_param'];
		@$report_param_remove= $_POST['report_param_remove'];
		//
		if ($report_id && $report_param) {
			$params= $api->exec('report_builder.report.get', array('id' => $report_id))['report']['params'];
			//
			if ($report_param_remove == '1' && $report_param_index != '') {
				array_splice($params['params'], $report_param_index, 1);
			}
			else if ($report_param_index != '') {
				$params['params'][$report_param_index]= $report_param;
			}
			else {
				if (empty($params)) $params['params']= [];
				$params['params'][]= $report_param;
				$report_param_index= count($params['params'])-1;
			}
			//
			$api->exec('report_builder.report.set', array('id' => $report_id, 'params' => $params));
			//
		}
		//
		return array('data' => array('errno' => '0', 'report_param_index' => $report_param_index));
	}

}}

?>
