<?php

namespace call_center{
class call_center
{
	static function API_check_call($api)
	{
//		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		//if ($_POST['chack_module_loaded'] == '1')
		{
			// проверяем что модуль загружен
			$module= $api->exec('module.get')['module'];
			if (!$module['call_center']) return array('data' => array('errno' => '-6'));
		}
		//
		$result= $api->exec('call_center.check_call');
		if ($result['call'])
		{
			$api->smarty->assign($result);
			//
			return array('html' => $api->smarty->fetch('call_center/call_info.tpl'), 'data' => $result);
		}
		//
		return array('data' => $result);
	}

}}

?>
