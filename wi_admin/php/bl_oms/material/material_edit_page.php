<?php

namespace bl_oms\material{
class material_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.material.get', $_POST['material']));
		$api->smarty->assign($api->exec('bl_oms.material_group.get'));
		//
		return array('html' => $api->smarty->fetch('bl_oms/material/material_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$material_id= $_POST['material']['id'];
		//
		$material_id
			?$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.SET')
			:$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.NEW');
		//
		$result= $api->exec('bl_oms.material.set', $_POST['material']);
		if (!$material_id) $material_id= $result['material']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.material.get', array('id' => $material_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_oms.material.del', $_POST['material']));
	}


}}

?>
