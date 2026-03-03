<?php

namespace bl_billing\customer_document{
class customer_document_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		$customer_document_id= $_POST['customer_document']['id'];
		$api->smarty->assign('customer_document', $_POST['customer_document']);
		//
		$component= $_POST['component'];
		if ($component == 'customer_document_file_table' && $customer_document_id) {
			$api->smarty->assign($api->exec('bl_billing.customer_document_file.get', array('customer_document_id' => $customer_document_id)));
			return array('html' => $api->smarty->fetch('bl_billing/customer_document/customer_document_file_table.tpl'));
		}
		//
		if ($customer_document_id) {
			$customer_document= $api->exec('bl_billing.customer_document.get', $_POST['customer_document'])['customer_document'];
			if ($_POST['customer_document']['customer_contact_readonly']) $customer_document['customer_contact_readonly']= true;
			$api->smarty->assign('customer_document', $customer_document);
		}
		//
		if ($customer_document_id)
			$api->smarty->assign($api->exec('bl_billing.customer_document_file.get', array('customer_document_id' => $customer_document_id)));

		$api->smarty->assign($api->exec('bl_billing.settings.get',
			array('name' => array('customer_document_type', 'customer_document_form', 'customer_document_status', 'autocheck', 'autocheck_status'))));

		if ($_POST['customer_document']['customer_id']) {
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $_POST['customer_document']['customer_id'])));
			$api->smarty->assign($api->exec('bl_billing.customer_contact.get', array('customer_id' => $_POST['customer_document']['customer_id'])));
		}
		//
		$api->smarty->assign('upload_max_filesize', ini_get('upload_max_filesize'));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_document/customer_document_edit_form.tpl'));
	}

	static function API_get_template($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		$customer_document_id= $_POST['customer_document']['id'];
		$api->smarty->assign('customer_document', $_POST['customer_document']);
		//
		$id= $_POST['customer_document_type'];
		if ($id)
		{
			$customer_document_type= $api->exec('bl_billing.settings.get', array('name' => 'customer_document_type'))['customer_document_type'][$id];
			if ($customer_document_type) {
				$customer_document_form= $api->exec('bl_billing.settings.get', array('name' => 'customer_document_form'))['customer_document_form'][$customer_document_type['document_form']];
				if ($customer_document_form)
				{
					if (!$customer_document_id && $_POST['customer_document'] && $_POST['customer_document']['customer_id']) {
						$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $_POST['customer_document']['customer_id'])));
						$api->smarty->assign($api->exec('bl_billing.customer_contact.get', array('customer_id' => $_POST['customer_document']['customer_id'])));
					}
					if ($customer_document_id) {
						$api->smarty->assign($api->exec('bl_billing.customer_document_file.get', array('customer_document_id' => $customer_document_id)));
					}
					return array('html' => $api->smarty->fetch('bl_billing/customer_document/'.$customer_document_form['template'].'.tpl'));
				}
			}
		}
	}

	static function API_set($api)
	{
		$customer_document_id= $_POST['customer_document']['id'];
		//
		$customer_document_id
			?$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.SET')
			:$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.NEW');
		//
		$customer_document= $_POST['customer_document'];
		$customer_document['clean_data']= 1;

		//
		return array('data' => $api->exec('bl_billing.customer_document.set', $customer_document));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.DEL');
		//
		return array('data' => $api->exec('bl_billing.customer_document.del', $_POST['customer_document']));
	}

	static function API_check($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.SET');
		//
		return array('data' => $api->exec('bl_billing.customer_document.check', array('id' => $_POST['customer_document']['id'])));
	}

	static function API_reset_autocheck($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.SET');
		//
		$api->exec('bl_billing.customer_document.set', array('id' => $_POST['customer_document']['id'], 'autocheck_status' => '0'));
		$autocheck_status_name= $api->exec('bl_billing.settings.get', array('name' => 'autocheck_status', 'id' => '0'))['autocheck_status']['name'];
		//
		return array('data' => array('errno' => '0', 'status' => '0', 'name' => $autocheck_status_name));
	}

}}

?>
