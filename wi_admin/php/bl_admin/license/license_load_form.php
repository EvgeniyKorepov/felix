<?php


namespace bl_admin\license{
class license_load_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.LICENSE.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_admin/license/license_load_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.LICENSE.SET');
		//
		$tmp_dir= '/var/lib/felix/bl_admin/temp';
		$tmp_filename= $tmp_dir.'/'.uniqid();
		// перемещаем файл лицензии
		rename($_FILES['license']['tmp_name'], $tmp_filename);
		//
		$_POST['license']['source']= 'file';
		$_POST['license']['filename']=  $tmp_filename;
		//
		try
		{
			$result= array('data' => $api->exec('bl_admin.license.set', $_POST['license']));
		}
		catch (\Exception $e)
		{
			unlink($tmp_filename);
			throw $e;
		}
		//
		return $result;
	}

}}

?>
