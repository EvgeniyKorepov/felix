<?php

namespace bl_oms\order{
class contact_number_comment_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.ORDER.GET');
		//
		return array('html' => $api->smarty->fetch('bl_oms/order/contact_number_comment_form.tpl'));
	}


}}

?>
