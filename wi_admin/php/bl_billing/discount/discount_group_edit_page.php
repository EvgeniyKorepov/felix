<?php

namespace bl_billing\discount{
class discount_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.GET');
		//
		$api->smarty->assign($api->exec('bl_billing.discount_group.get', $_POST['discount_group']));
		$api->smarty->assign('discount_group_', $api->exec('bl_billing.discount_group.get')['discount_group']);
		//
		return array('html' => $api->smarty->fetch('bl_billing/discount/discount_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$discount_group_id= $_POST['discount_group']['id'];
		//
		$discount_group_id
			?$api->require_priv('BL_BILLING.DISCOUNT.SET')
			:$api->require_priv('BL_BILLING.DISCOUNT.NEW');
		//
		$result= $api->exec('bl_billing.discount_group.set', $_POST['discount_group']);
		if (!$discount_group_id) $discount_group_id= $result['discount_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.discount_group.get', array('id' => $discount_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.DEL');
		//
		return array('data' => $api->exec('bl_billing.discount_group.del', $_POST['discount_group']));
	}


}}

?>
