<?php

namespace bl_billing\contract{
class num_format_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.BASIC_CONTRACT.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_billing/contract/num_format_edit_form.tpl'));
	}

}}

?>
