<?php

namespace bl_inventory\inv_item_type{
class inv_item_type_edit_page
{
	// директория размещения загруженных файлов
	const IMAGE_FILE_DIR=	'/var/lib/felix/bl_inventory/inv_item_type_images/';

	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		$api->smarty->assign('module', $module);
		//
		$api->smarty->assign($api->exec('bl_inventory.inv_item_type.get', $_POST['inv_item_type']));
		$api->smarty->assign($api->exec('bl_inventory.inv_item_type_group.get'));
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('sn_type'))));
		//
		if ($module['bl_billing'])
		{
			$api->smarty->assign($api->exec('bl_billing.payment_type.get', array('oper' => '-1')));
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		}
		//
		$api->smarty->assign('upload_max_filesize', ini_get('upload_max_filesize'));
		//
		$img_filename= self::IMAGE_FILE_DIR.intval($_POST['inv_item_type']['id']);
		if (file_exists($img_filename)) {
			$api->smarty->assign('filemtime', filemtime($img_filename));
		}
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item_type/inv_item_type_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$inv_item_type_id= $_POST['inv_item_type']['id'];
		//
		$inv_item_type_id
			?$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.SET')
			:$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.NEW');
		//
		$result= $api->exec('bl_inventory.inv_item_type.set', $_POST['inv_item_type']);
		if (!$inv_item_type_id) $inv_item_type_id= $result['inv_item_type']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_inventory.inv_item_type.get', array('id' => $inv_item_type_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.DEL');
		//
		$data= $api->exec('bl_inventory.inv_item_type.del', $_POST['inv_item_type']);
		if (!$data['errno']) {
			$img_filename= self::IMAGE_FILE_DIR.intval($_POST['inv_item_type']['id']);
			if (file_exists($img_filename)) unlink($img_filename);
		}
		return array('data' => $data);
	}

}}

?>
