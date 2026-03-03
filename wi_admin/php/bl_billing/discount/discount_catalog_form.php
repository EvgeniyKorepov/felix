<?php

namespace bl_billing\discount{
class discount_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.DISCOUNT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_billing.discount_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_billing/discount/discount_catalog_form.tpl'));
	}


}}

?>
