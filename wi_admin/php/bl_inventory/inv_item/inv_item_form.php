<?php

namespace bl_inventory\inv_item{
class inv_item_form
{
	// директория размещения загруженных файлов
	const IMAGE_FILE_DIR=	'/var/lib/felix/bl_inventory/inv_item_type_images/';
	//
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		// получаем список загруженных модулей
		$module= $api->exec('module.get')['module'];
		//
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('location_type', 'sn_type'))));
		$inv_item= $api->exec('bl_inventory.inv_item.get', $_POST['inv_item'])['inv_item'];
		$api->smarty->assign('inv_item', $inv_item);
		$api->smarty->assign($api->exec('bl_inventory.inv_movement.get', array('inv_item_id' => $_POST['inv_item']['id'], 'sort' => 'inv_movement.id', 'sort_desc' => '1')));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		if ($module['bl_billing'])
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		$img_filename= self::IMAGE_FILE_DIR.intval($inv_item['inv_item_type_id']);
		if (file_exists($img_filename)) {
			$api->smarty->assign('filemtime', filemtime($img_filename));
		}
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_item/inv_item_form.tpl'));
	}

	static function API_get_by_sn($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM.GET');
		//
		$inv_item= $api->exec('bl_inventory.inv_item.get', array('sn' => $_POST['serial_number']))['inv_item'];
		//
		if (count($inv_item) == 1)
		{// нашли одну уникальную ТМЦ
			$_POST['inv_item']['id']= $inv_item[0]['id'];
			return self::API_get($api);
		}
	}
}}

?>
