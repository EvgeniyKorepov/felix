<?php

namespace bl_inventory\inv_document{
class inv_document
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_DOCUMENT.GET');
		//
		return array('data' => $api->exec('bl_inventory.inv_document.get', array('id' => $_POST['inv_document_id'])));
	}
}}

?>
