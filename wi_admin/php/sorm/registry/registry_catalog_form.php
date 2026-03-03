<?php

namespace sorm\registry{
class registry_catalog_form
{
	static function API_get($api)
	{
		$api->require_priv('SORM.REGISTRY.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('sorm.sorm_system.get', array('registry' => '1')));
		//
		return array('html' => $api->smarty->fetch('sorm/registry/registry_catalog_form.tpl'));
	}

}}

?>
