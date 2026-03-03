<?php

namespace bl_inventory\inv_item_type{
class inv_item_type
{
	static function API_get($api)
	{
		$api->require_priv('BL_INVENTORY.INV_ITEM_TYPE.GET');
		//
		return array('data' => $api->exec('bl_inventory.inv_item_type.get', array('id' => $_POST['inv_item_type_id'])));
	}

}}

?>
