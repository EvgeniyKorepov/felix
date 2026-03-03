<?php

namespace bl_inventory\inv_document{
class inv_document_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_DOCUMENT.GET');
		//
		$api->smarty->assign($api->exec('bl_inventory.settings.get', array('name' => array('inv_document_type'))));
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_inventory/inv_document/inv_document_form.tpl'));
	}

	static function API_set($api)
	{
		$inv_document_id= $_POST['inv_document']['id'];
		//
		$inv_document_id
			?$api->require_priv('BL_INVENTORY.INV_DOCUMENT.SET')
			:$api->require_priv('BL_INVENTORY.INV_DOCUMENT.NEW');
		//
		return array('data' => $api->exec('bl_inventory.inv_document.set', $_POST['inv_document']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_INVENTORY.INV_DOCUMENT.DEL');
		//
		return array('data' => $api->exec('bl_inventory.inv_document.del', $_POST['inv_document']));
	}


}}

?>
