<?php

namespace bl_oms\settings{
class order_ad_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		$data= $api->exec('bl_oms.order_ad.get', array('id' => $_POST['settings']['id']))['order_ad'];
		$data2= array();
		{
			if (!$_POST['settings']['id'])
			{
				foreach($data as $d) {	$d['active']= '1'; $data2[$d['id']]= $d;}
				$api->smarty->append('settings', array('data' => $data2), true);
			}
			else $api->smarty->append('settings', array('data' => $data), true);
			//
		}
		//
		return array('html' => $api->smarty->fetch('bl_oms/settings/settings_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		$data= $_POST['settings']['data'];
		return array('data' => $api->exec('bl_oms.order_ad.set', $data));
	}

}}

?>
