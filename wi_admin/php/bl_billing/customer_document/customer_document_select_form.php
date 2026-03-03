<?php

namespace bl_billing\customer_document{
class customer_document_select_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_document_status', 'customer_document_type', 'autocheck_status'))));
		//
		$api->smarty->assign('admin_settings', $api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'customer_document_select', 'param' => 'customer_document_select'))['admin_settings']['customer_document_select']);
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_document/customer_document_select_form.tpl'));
	}

	static function API_select($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.customer_document.get', $_POST['customer_document_select']));
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_document_status', 'customer_document_type', 'autocheck_status'))));
		//
		$api->smarty->assign('admin_settings', $api->exec('bl_admin.settings.get',
			array('name' => 'admin_settings', 'id' => $api->admin_id, 'default_id' => 'customer_document_select', 'param' => 'customer_document_select'))['admin_settings']['customer_document_select']);
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_document/customer_document_select_result.tpl'));
	}

}}

?>
