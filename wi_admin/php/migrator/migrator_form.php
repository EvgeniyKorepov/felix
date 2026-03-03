<?php

namespace migrator{
class migrator_form
{
	const MIGRATOR_TEMP_DIR= '/var/lib/felix/migrator/temp/';

	static function API_get($api)
	{
//		$api->require_priv('BL_BILLING.CUSTOMER.NEW');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$mg_page= $_POST['mg_page']; if (!$mg_page) $mg_page= 'scheme';
		$api->smarty->assign('mg_page', $mg_page);
		$mg_scheme= $_POST['mg_scheme'];
		$api->smarty->assign('mg_scheme', $mg_scheme);
		$api->smarty->assign('mg_mode', $_POST['mg_mode']);
		//
		$scheme= $api->exec('migrator.settings.get', array('name' => array('scheme')))['scheme'];
		//
		if ($mg_page == 'scheme') {
			array_map('unlink', glob(self::MIGRATOR_TEMP_DIR.'*'));
		}
		if ($mg_page == 'data') {
			$api->smarty->assign('upload_max_filesize', ini_get('upload_max_filesize'));
			//
			$files = array_diff(scandir(self::MIGRATOR_TEMP_DIR), array('.', '..'));
			foreach ($files as $f) {
				foreach ($scheme[$mg_scheme]['files'] as &$sf) {
					if ($sf['name'] == $f) {
						$sf['loaded']= '1';
					}
				}
			}
		}
		$api->smarty->assign('scheme', $scheme);
		$api->smarty->assign($api->exec('migrator.settings.get', array('name' => array('mode'))));
		//
		//
		return array('html' => $api->smarty->fetch('migrator/migrator_form.tpl'));
	}

	//
	static function API_upload($api)
	{
		$mg_scheme= $_POST['mg_scheme'];
		$name= $_POST['name'];
		//
		$scheme= $api->exec('migrator.settings.get', array('name' => array('scheme')))['scheme'][$mg_scheme];
		$ok= false;
		// проверка в целях безопасности
		foreach ($scheme['files'] as $f) {
			if ($f['name'] == $name) {$ok= true; break;}
		}
		//
		$status= 'fail';
		$error_details= '';
		if ($ok) {
			if ($_FILES['migrator_file']) {
				$tmp_filename= $_FILES['migrator_file']['tmp_name'];
				if ($tmp_filename && !$_FILES['migrator_file']['error']) {
					//
					rename($tmp_filename, self::MIGRATOR_TEMP_DIR.$name);
					$status= 'ok';
				}
			}
		}
		//
		$result= array('errno' => 0, 'status' => $status, 'error_details' => $error_details);
		//
		return array('data' => $result);
	}

	//
	static function API_delete($api)
	{
		$mg_scheme= $_POST['mg_scheme'];
		$name= $_POST['name'];
		//
		$scheme= $api->exec('migrator.settings.get', array('name' => array('scheme')))['scheme'][$mg_scheme];
		$ok= false;
		// проверка в целях безопасности
		foreach ($scheme['files'] as $f) {
			if ($f['name'] == $name) {$ok= true; break;}
		}
		//
		if ($ok) {
			$filename= self::MIGRATOR_TEMP_DIR.$name;
			if (is_file($filename))	unlink ($filename);
		}
		return array('data' => array('errno' => 0));
	}

	//
	static function API_migrate($api)
	{
		$mg_scheme= $_POST['mg_scheme'];
		$mg_mode= $_POST['mg_mode'];
		//
		return array('data' => $api->exec('migrator.migration.start', array('mg_scheme' => $mg_scheme, 'mg_mode' => $mg_mode)));
	}

	//
	static function API_stop($api)
	{
		return array('data' => $api->exec('migrator.migration.stop'));
	}

	//
	static function API_status($api)
	{
		return array('data' => $api->exec('migrator.migration.status'));
	}

}}

?>
