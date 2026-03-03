<?php

namespace bl_oms\material{
class material_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_oms.material.get', array('tree' => '1')));
		//
		return array('html' => $api->smarty->fetch('bl_oms/material/material_catalog_form.tpl'));
	}


}}

?>
