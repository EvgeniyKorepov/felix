<?php

namespace bl_billing\customer_group{
class customer_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_GROUP.GET');
		//
		if ($_POST['customer_group']) {
			$extra_group= $_POST['customer_group']['extra_group'];
			$customer_group= $api->exec('bl_billing.customer_group.get', $_POST['customer_group'])['customer_group'];
			if (isset($extra_group) && $_POST['customer_group']['id'] == 0) {
				// задаем тип группы для новой группы
				$customer_group['extra_group']= $extra_group;
			}
			$api->smarty->assign('customer_group', $customer_group);
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/customer_group/customer_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$customer_group_id= $_POST['customer_group']['id'];
		//
		$customer_group_id
			?$api->require_priv('BL_BILLING.CUSTOMER_GROUP.SET')
			:$api->require_priv('BL_BILLING.CUSTOMER_GROUP.NEW');
		//
		$result= $api->exec('bl_billing.customer_group.set', $_POST['customer_group']);
		if (!$customer_group_id) $customer_group_id= $result['customer_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.customer_group.get', array('id' => $customer_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_GROUP.DEL');
		//
		return array('data' => $api->exec('bl_billing.customer_group.del', $_POST['customer_group']));
	}

}}

?>
