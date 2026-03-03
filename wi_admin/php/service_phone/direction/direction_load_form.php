<?php

namespace service_phone\direction{
class direction_load_form
{
	static function API_get($api)
	{
//		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('service_phone/direction/direction_load_form.tpl'));
	}

	static function API_set($api)
	{
//		$api->require_priv('BL_BILLING.BILLING_SCHEME.DEL');
		//
		$file= file_get_contents($_FILES['directions']['tmp_name']);
		if (!$file) $file= '';
		// если файл содержит не UTF-8 символы, конвертируем его в UTF-8 (предполагаем что он в кодировке windows-1251)
		// пс: универсальное определение кодировки - отдельная песня
		if (!json_encode($file, JSON_UNESCAPED_UNICODE)) $file= mb_convert_encoding($file, 'UTF-8', 'windows-1251');
		//
		$_POST['direction']['filedata']= $file;
		$_POST['direction']['filename']= $_FILES['directions']['name'];
		return array('data' => $api->exec('service_phone.direction.set', $_POST['direction']));
	}

}}

?>
