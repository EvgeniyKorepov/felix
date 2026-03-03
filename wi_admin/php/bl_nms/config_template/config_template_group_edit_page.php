<?php

namespace bl_nms\config_template{
class config_template_group_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.CONFIG_TEMPLATE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.config_template_group.get', $_POST['config_template_group']));
		$api->smarty->assign('config_template_group_', $api->exec('bl_nms.config_template_group.get')['config_template_group']);
		//
		return array('html' => $api->smarty->fetch('bl_nms/config_template/config_template_group_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$config_template_group_id= $_POST['config_template_group']['id'];
		//
		$config_template_group_id
			?$api->require_priv('BL_NMS.CONFIG_TEMPLATE.SET')
			:$api->require_priv('BL_NMS.CONFIG_TEMPLATE.NEW');
		//
		$result= $api->exec('bl_nms.config_template_group.set', $_POST['config_template_group']);
		if (!$config_template_group_id) $config_template_group_id= $result['config_template_group']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_nms.config_template_group.get', array('id' => $config_template_group_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.CONFIG_TEMPLATE.DEL');
		//
		return array('data' => $api->exec('bl_nms.config_template_group.del', $_POST['config_template_group']));
	}

}}

?>
