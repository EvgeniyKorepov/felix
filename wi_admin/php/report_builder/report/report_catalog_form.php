<?php

namespace report_builder\report{
class report_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('REPORT_BUILDER.REPORT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$params= array('tree' => '1');
		$r= $api->get_priv(array('REPORT_BUILDER.REPORT.SET'));
		$api->smarty->assign($r);
		if (!@$r['admin_session']['admin_priv']['REPORT_BUILDER.REPORT.SET']) {
			$params['admin_id']= $api->admin_id;
		}
		//
		$api->smarty->assign($api->exec('report_builder.report_group.get', $params));
		//
		return array('html' => $api->smarty->fetch('report_builder/report/report_catalog_form.tpl'));
	}


}}

?>
