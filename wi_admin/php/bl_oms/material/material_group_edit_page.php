<?php

namespace bl_oms\material{
class material_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.GET');
		//
		$api->smarty->assign($api->exec('bl_oms.material_group.get', $_POST['material_group']));
		$api->smarty->assign('material_group_', $api->exec('bl_oms.material_group.get')['material_group']);
		//
		return array('html' => $api->smarty->fetch('bl_oms/material/material_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$material_group_id= $_POST['material_group']['id'];
		//
		$material_group_id
			?$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.SET')
			:$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.NEW');
		//
		$result= $api->exec('bl_oms.material_group.set', $_POST['material_group']);
		if (!$material_group_id) $material_group_id= $result['material_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_oms.material_group.get', array('id' => $material_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_OMS.TP.MATERIAL_TYPE.DEL');
		//
		return array('data' => $api->exec('bl_oms.material_group.del', $_POST['material_group']));
	}


}}

?>
