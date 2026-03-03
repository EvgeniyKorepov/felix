<?php

namespace bl_billing\customer_contact{
class customer_contact_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_CONTACT.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.customer_contact.get', $_POST['customer_contact']));
		if ($_POST['customer_contact']['customer_id']) {
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('id' => $_POST['customer_contact']['customer_id'], 'result' => 'customer')));
			$customer_contact_id= $_POST['customer_contact']['id'];
			if ($customer_contact_id) {
				$api->smarty->assign($api->exec('bl_billing.customer_document.get', array(
						'customer_id' => $_POST['customer_contact']['customer_id'],
						'customer_contact_id' => $customer_contact_id
					)));
				$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'customer_document_type')));

				$api->smarty->assign($api->exec('bl_billing.settings.get',
					array('name' => array('customer_document_type', 'customer_document_status'))));

			}
		}
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'customer_contact_type')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_contact/customer_contact_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$customer_contact_id= $_POST['customer_contact']['id'];
		//
		$customer_contact_id
			?$api->require_priv('BL_BILLING.CUSTOMER_CONTACT.SET')
			:$api->require_priv('BL_BILLING.CUSTOMER_CONTACT.NEW');
		//
		return array('data' => $api->exec('bl_billing.customer_contact.set', $_POST['customer_contact']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_CONTACT.DEL');
		//
		return array('data' => $api->exec('bl_billing.customer_contact.del', $_POST['customer_contact']));
	}

}}

?>
