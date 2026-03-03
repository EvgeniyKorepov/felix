<?php

namespace bl_billing\customer_document{
class customer_document_file
{
	// директория размещения загруженных файлов
	const CUSTOMER_DOCUMENT_FILE_DIR=	'/var/lib/felix/bl_billing/customer_document_files/';

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.SET');
		//
		$data= array (
			'errno' => '-1'
		);
		//
		if ($_FILES['customer_document_file']) {
			$tmp_filename= $_FILES['customer_document_file']['tmp_name'];
			if ($tmp_filename && !$_FILES['customer_document_file']['error']) {
				//
				$filename= end(explode('/', $_FILES['customer_document_file']['name']));
				$tmp_filename_= self::CUSTOMER_DOCUMENT_FILE_DIR.'temp';
				rename($tmp_filename, $tmp_filename_);
				//
				$result= $api->exec('bl_billing.customer_document_file.set', array(
					'id' => '0',
					'customer_document_id' => $_POST['customer_document_id'],
					'tmp_filename' => $tmp_filename_,
					'filename' => $filename,
					'mime_type' => $_FILES['customer_document_file']['type'],
					'size' => $_FILES['customer_document_file']['size']
				));
				//
				$data['errno']= '0';
				return array('data' => $data);
			}
			//
			if ($_FILES['customer_document_file']['error'])
				$data['errno']= $_FILES['customer_document_file']['error'];
		}
		$data['errstr']= 'File upload error.';
		//
		return array('data' => $data);
	}

	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.GET');
		//
		$content_disposition= $_POST['content_disposition'];
		$customer_document_file= $api->exec('bl_billing.customer_document_file.get', array('id' => $_POST['customer_document_file_id']))['customer_document_file'];
		if ($customer_document_file) {
			ob_clean();
			header('Content-Type: '.$customer_document_file['mime_type']);
			if ($content_disposition == 'inline') header('Content-Disposition: inline; filename="'.$customer_document_file['filename'].'"'); //
            else if ($content_disposition == 'attachment') header('Content-Disposition: attachment; filename="'.$customer_document_file['filename'].'"'); //
			$filename= self::CUSTOMER_DOCUMENT_FILE_DIR.intval($_POST['customer_document_file_id']);
			print file_get_contents($filename);
		}
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.CUSTOMER_DOCUMENT.SET');
		//
		return array('data' => $api->exec('bl_billing.customer_document_file.del', array(
				'customer_document_id' => $_POST['customer_document_id'],
				'id' => $_POST['customer_document_file_id'],
			)));
	}

}}

?>
