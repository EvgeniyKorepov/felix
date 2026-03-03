<?php

namespace bl_billing\customer_document{
class customer_document_select_settings_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'customer_document_select', 'param' => 'customer_document_select')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_document/customer_document_select_settings_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		return array('data' => $api->exec('bl_admin.settings.set',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'param' => 'customer_document_select', 'data' => $_POST['customer_document_select'])));
	}

}}

?>
