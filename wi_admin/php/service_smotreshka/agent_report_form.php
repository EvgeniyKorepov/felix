<?php

namespace service_smotreshka{
class agent_report_form
{
	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('service_smotreshka/report/agent_report_form.tpl'));
	}

	static function API_get_document($api)
	{
//		$api->require_priv('BL_BILLING.REPORT.PAY_IN_HISTORY');
		//
		$report= $_POST['report'];
		//
		$api->smarty->assign($api->exec('service_smotreshka.agent_report.get', $report));
		//
		$document_template_id= $report['document_template_id'];
		$document_template= $api->exec('service_smotreshka.settings.get', array('name' => 'document_template', 'id' => $document_template_id))['document_template'];
		$template= $document_template['file'];
		if ($template)
		{
			$template['filename']= '/var/lib/felix/service_smotreshka/document_templates/'.$document_template_id;
			$template['name']= $document_template['name'];
			//
			$doc_template= new \common\doc_template($api->smarty);
			$doc_template->print_file($template, array());
		}
		return;
	}

}}

?>
