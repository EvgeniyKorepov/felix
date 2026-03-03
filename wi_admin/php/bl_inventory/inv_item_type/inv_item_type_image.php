<?php

namespace bl_inventory\inv_item_type{
class inv_item_type_image
{
	// директория размещения загруженных файлов
	const IMAGE_FILE_DIR=	'/var/lib/felix/bl_inventory/inv_item_type_images/';

	static function API_set($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.SET');
		//
		$data= array (
			'errno' => '-1'
		);
		//
		if ($_FILES['inv_item_type_image']) {
			$tmp_filename= $_FILES['inv_item_type_image']['tmp_name'];
			if ($tmp_filename && !$_FILES['inv_item_type_image']['error']) {
				//
				$filename= end(explode('/', $_FILES['inv_item_type_image']['name']));
				//
				$inv_item_type_id= intval($_POST['inv_item_type_id']);
				if ($inv_item_type_id > 0) {
					$filename_= self::IMAGE_FILE_DIR.$inv_item_type_id;
					unlink($filename_);
					rename($tmp_filename, $filename_);
				}
				//
				$data['errno']= '0';
				$data['src']= '/php/api.php?method=bl_inventory.inv_item_type.inv_item_type_image.get&id='.$inv_item_type_id.'#'.time();
				//
				return array('data' => $data);
			}
			//
			if ($_FILES['inv_item_type_image']['error'])
				$data['errno']= $_FILES['inv_item_type_image']['error'];
		}
		$data['errstr']= 'File upload error.';
		//
		return array('data' => $data);
	}

	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.GET');
		//
		ob_clean();
		header('Content-Type: image');
		$filename= self::IMAGE_FILE_DIR.intval($_GET['id']);
		print file_get_contents($filename);
	}

	static function API_del($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.SET');
		//
		$inv_item_type_id= intval($_POST['inv_item_type_id']);
		if ($inv_item_type_id > 0) {
			$filename_= self::IMAGE_FILE_DIR.$inv_item_type_id;
			unlink($filename_);
		}
		$data['errno']= '0';
		//
		return array('data' => $data);

	}

}}

?>
