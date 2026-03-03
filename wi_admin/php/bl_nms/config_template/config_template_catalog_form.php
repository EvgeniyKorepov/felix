<?php

namespace bl_nms\config_template{
class config_template_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.CONFIG_TEMPLATE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.config_template_group.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_nms/config_template/config_template_catalog_form.tpl'));
	}

}}

?>
