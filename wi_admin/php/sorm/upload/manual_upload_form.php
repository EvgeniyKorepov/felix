<?php

namespace sorm\upload{
class manual_upload_form
{
	//
	static function API_get($api)
	{
		$api->require_priv('SORM.UPLOAD.MANUAL_UPLOAD');
		//
		$api->smarty->assign($api->exec('sorm.sorm_system.get'));
		//
		return array('html' => $api->smarty->fetch('sorm/upload/manual_upload_form.tpl'));
	}

	//
	static function API_upload($api)
	{
		$api->require_priv('SORM.UPLOAD.MANUAL_UPLOAD');
		//
		return array('data' => $api->exec('sorm.sync', $_POST['manual_upload'], ['timeout' => 300]));
	}

}}

?>
