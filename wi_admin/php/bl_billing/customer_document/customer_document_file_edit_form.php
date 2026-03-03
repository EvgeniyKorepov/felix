<?php

namespace bl_billing\customer_document{
class customer_document_file_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.customer_document_file.get', array('id' => $_POST['customer_document_file']['id'])));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_document/customer_document_file_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.SET');
		//
		return array('data' => $api->exec('bl_billing.customer_document_file.set', $_POST['customer_document_file']));
	}

}}

?>
