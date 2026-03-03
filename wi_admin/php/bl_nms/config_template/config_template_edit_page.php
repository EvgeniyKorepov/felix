<?php

namespace bl_nms\config_template{
class config_template_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_NMS.CONFIG_TEMPLATE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_nms.config_template_group.get'));
		$api->smarty->assign($api->exec('bl_nms.config_template.get', $_POST['config_template']));
		//
		return array('html' => $api->smarty->fetch('bl_nms/config_template/config_template_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$config_template_id= $_POST['config_template']['id'];
		//
		$config_template_id
			?$api->require_priv('BL_NMS.CONFIG_TEMPLATE.SET')
			:$api->require_priv('BL_NMS.CONFIG_TEMPLATE.NEW');
		//
		$result= $api->exec('bl_nms.config_template.set', $_POST['config_template']);
		if (!$config_template_id) $config_template_id= $result['config_template']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_nms.config_template.get', array('id' => $config_template_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_NMS.CONFIG_TEMPLATE.DEL');
		//
		$data= $api->exec('bl_nms.config_template.del', $_POST['config_template']);
		if (!$data['errno']) {
			$img_filename= self::IMAGE_FILE_DIR.intval($_POST['config_template']['id']);
			if (file_exists($img_filename)) unlink($img_filename);
		}
		return array('data' => $data);
	}


}}

?>
