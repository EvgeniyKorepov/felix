<?php

namespace cat_subnet{
class subnet_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.GET');
		//
		$component= $_POST['component'];
		//
		$api->smarty->assign($api->exec('cat_subnet.subnet_group.get'));
		$api->smarty->assign($api->exec('cat_subnet.subnet.get', $_POST['subnet']));
		$primary_subnet_id= $api->smarty->getTemplateVars('subnet')['primary_subnet_id'];
		//
		if ((!$component || $component == 'subnet_bind_table') && $primary_subnet_id == 0)
		{
			if ($_POST['subnet']['id'])	$api->smarty->assign($api->exec('cat_subnet.subnet_bind.get', array('subnet_id' => $_POST['subnet']['id'])));
			if ($component) return array('html' => $api->smarty->fetch('cat_subnet/subnet_bind_table.tpl'));
		}
		if ($primary_subnet_id != 0)
		{
			$primary_subnet= $api->exec('cat_subnet.subnet.get', array('primary_subnet_id' => '0'))['subnet'];
			$api->smarty->assign('primary_subnet', $primary_subnet);
		}
		$netmask= array();
		for ($i=0; $i <= 32; $i++)
		{
			$netmask[]=long2ip(0xffffffff << (32 - $i));
		}
		$api->smarty->assign('netmask', $netmask);
		//
		//
		return array('html' => $api->smarty->fetch('cat_subnet/subnet_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$subnet_id= $_POST['subnet']['id'];
		//
		$subnet_id
			?$api->require_priv('CAT_SUBNET.SUBNET.SET')
			:$api->require_priv('CAT_SUBNET.SUBNET.NEW');
		//
		$result= $api->exec('cat_subnet.subnet.set', $_POST['subnet']);
		if (!$subnet_id) $subnet_id= $result['subnet']['id'];
		//
		return array('data' => array_replace($result, $api->exec('cat_subnet.subnet.get', array('id' => $subnet_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('CAT_SUBNET.SUBNET.DEL');
		//
		return array('data' => $api->exec('cat_subnet.subnet.del', $_POST['subnet']));
	}


}}

?>
