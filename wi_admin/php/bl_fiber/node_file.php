<?php

namespace bl_fiber{
class node_file
{
	// директория размещения загруженных файлов
	const NODE_FILE_DIR=	'/var/lib/felix/bl_fiber/fiber_node_files/';

	static function API_set($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		$data= array (
			'errno' => '-1'
		);
		//
		if ($_FILES['node_file']) {
			$tmp_filename= $_FILES['node_file']['tmp_name'];
			if ($tmp_filename && !$_FILES['node_file']['error']) {
				//
				$filename= end(explode('/', $_FILES['node_file']['name']));
				$tmp_filename_= self::NODE_FILE_DIR.'temp';
				rename($tmp_filename, $tmp_filename_);
				//
				$result= $api->exec('bl_fiber.node_file.set', array(
					'id' => '0',
					'node_id' => $_POST['node_id'],
					'tmp_filename' => $tmp_filename_,
					'filename' => $filename,
					'mime_type' => $_FILES['node_file']['type'],
					'size' => $_FILES['node_file']['size']
				));
				//
				$data['errno']= '0';
				return array('data' => $data);
			}
			//
			if ($_FILES['node_file']['error'])
				$data['errno']= $_FILES['node_file']['error'];
		}
		$data['errstr']= 'File upload error.';
		//
		return array('data' => $data);
	}

	static function API_get($api)
	{
		$api->require_priv('BL_FIBER.MAP.GET');
		//
		$content_disposition= $_POST['content_disposition'];
		$node_file= $api->exec('bl_fiber.node_file.get', array('id' => $_POST['node_file_id']))['node_file'];
		if ($node_file) {
			ob_clean();
			header('Content-Type: '.$node_file['mime_type']);
			if ($content_disposition == 'inline') header('Content-Disposition: inline; filename="'.$node_file['filename'].'"'); //
            else if ($content_disposition == 'attachment') header('Content-Disposition: attachment; filename="'.$node_file['filename'].'"'); //
			//
			$filename= self::NODE_FILE_DIR.intval($_POST['node_file_id']);
			print file_get_contents($filename);
		}
	}

	static function API_del($api)
	{
		$api->require_priv('BL_FIBER.MAP.SET');
		//
		return array('data' => $api->exec('bl_fiber.node_file.del', array(
				'node_id' => $_POST['node_id'],
				'id' => $_POST['node_file_id'],
			)));
	}

}}

?>
