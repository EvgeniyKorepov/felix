<?php

namespace pm_scratch_card{
class card_set_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('PM_SCRATCH_CARD.CARD_SET.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('pm_scratch_card.scratch_card_set.get', $_POST['scratch_card_set']));
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('currency'))));
		//
		return array('html' => $api->smarty->fetch('pm_scratch_card/card_set_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$scratch_card_set_id= $_POST['scratch_card_set']['id'];
		//
		$scratch_card_set_id
			?$api->require_priv('PM_SCRATCH_CARD.CARD_SET.SET')
			:$api->require_priv('PM_SCRATCH_CARD.CARD_SET.NEW');
		//
		if ($_FILES['cards']['tmp_name']) $file= file_get_contents($_FILES['cards']['tmp_name']);
		if (!$file) $file= '';
		// если файл содержит не UTF-8 символы, конвертируем его в UTF-8
		if (!json_encode($file, JSON_UNESCAPED_UNICODE)) $file= mb_convert_encoding($file, 'HTML-ENTITIES', 'UTF-8');
		//
		$_POST['scratch_card_set']['cards']= $file;
		$_POST['scratch_card_set']['filename']= $_FILES['cards']['name'];
		return array('data' => $api->exec('pm_scratch_card.scratch_card_set.set', $_POST['scratch_card_set']));
	}

	static function API_del($api)
	{
		$api->require_priv('PM_SCRATCH_CARD.CARD_SET.DEL');
		//
		return array('data' => $api->exec('pm_scratch_card.scratch_card_set.del', $_POST['scratch_card_set']));
	}
}}

?>
