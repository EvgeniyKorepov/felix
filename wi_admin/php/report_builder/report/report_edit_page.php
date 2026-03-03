<?php

namespace report_builder\report{
class report_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.SET');
		//
		$report_id= $_POST['report']['id'];
		//
		$api->smarty->assign($api->exec('report_builder.report.get', $_POST['report']));
		$report_tree= $api->exec('report_builder.report.get', array('tree' => '1')); // дерево отчетов
		$api->smarty->assign('report_tree', $report_tree);
		$api->smarty->assign($api->exec('report_builder.report_group.get'));
		$api->smarty->assign($api->get_priv(array('REPORT_BUILDER.REPORT.SET')));
		//
		if ($report_id != 0)
		{
			// получаем число администраторов которым доступен отчет
			$admin_count= count($api->exec('report_builder.report_admin.get', array('report_id' => $report_id, 'result' => ''))['report_admin']);
			$api->smarty->assign('admin_count', $admin_count);
			//
			if ($_POST['component'] == 'report_admin_count')
			{
				return array('html' => $api->smarty->fetch('report_builder/report/report_admin_count.tpl'));
			}
		}
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$report_id= $_POST['report']['id'];
		//
		$report_id
			?$api->require_priv('REPORT_BUILDER.REPORT.SET')
			:$api->require_priv('REPORT_BUILDER.REPORT.NEW');
		//
		$result= $api->exec('report_builder.report.set', $_POST['report']);
		if (!$report_id) $report_id= $result['report']['id'];
		//
		return array('data' => array_replace($result, $api->exec('report_builder.report.get', array('id' => $report_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.DEL');
		//
		return array('data' => $api->exec('report_builder.report.del', $_POST['report']));
	}

	static function API_copy($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.NEW');
		//
		$result= $api->exec('report_builder.report.copy', $_POST['report']);
		//
		return array('data' => array_replace($result, $api->exec('report_builder.report.get', array('id' => $result['report']['id']))));
	}

}}

?>
