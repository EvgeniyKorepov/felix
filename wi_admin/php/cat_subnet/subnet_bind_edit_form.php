<?php

namespace cat_subnet{
class subnet_bind_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.GET');
		//
		$api->smarty->assign($api->exec('cat_subnet.subnet_bind.get', $_POST['subnet_bind']));
		//
		return array('html' => $api->smarty->fetch('cat_subnet/subnet_bind_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.SET');
		//
		return array('data' => $api->exec('cat_subnet.subnet_bind.set', $_POST['subnet_bind']));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.SET');
		//
		return array('data' => $api->exec('cat_subnet.subnet_bind.del', $_POST['subnet_bind']));
	}


}}

?>
