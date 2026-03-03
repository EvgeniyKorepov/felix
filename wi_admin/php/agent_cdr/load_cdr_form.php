<?php

namespace agent_cdr{
class load_cdr_form
{
	static function API_get($api)
	{
//		$api->require_priv('CAT_ADDRESS.ADDRESS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		$api->smarty->assign($api->exec('agent_cdr.settings.get', array('name' => 'format')));
		//
		return array('html' => $api->smarty->fetch('agent_cdr/load_cdr_form.tpl'));
	}

	static function API_set($api)
	{
//		$api->require_priv('BL_BILLING.BILLING_SCHEME.DEL');
		//
		//$file= file_get_contents($_FILES['cdrs']['tmp_name']);
		//if (!$file) $file= '';
		// если файл содержит не UTF-8 символы, конвертируем его в UTF-8 (предполагаем что он в кодировке windows-1251)
		// пс: универсальное определение кодировки - отдельная песня
		//if (!json_encode($file, JSON_UNESCAPED_UNICODE)) $file= mb_convert_encoding($file, 'UTF-8', 'windows-1251');
		//
		//$_POST['cdr']['filedata']= $file;
		//$_POST['cdr']['filename']= $_FILES['cdrs']['name'];
		$_POST['cdr']['source']= 'file';
		$_POST['cdr']['filename']= $_FILES['cdrs']['tmp_name'];
		return array('data' => $api->exec('agent_cdr.load_cdr', $_POST['cdr']));
	}

}}

?>
