<?php

namespace bl_admin\license{
class license_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.LICENSE.GET');
		//
		$license= $api->exec('bl_admin.license.get')['license'];
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => array('module_license_param', 'module_group'))));
		$module= $api->exec('bl_admin.settings.get', array('name' => array('module')))['module'];
		ksort($module, SORT_STRING);
		$api->smarty->assign('module', $module);
		// получаем текущие значения лимитов для модулей лицензии
		error_reporting(0);
		foreach ($license['product'][0]['module'] as &$lm) {
			$get_limits= false;
			foreach ($lm as $name => $value) {
				if ($name != 'name') {
					$get_limits= true;
					break;
				}
			}
			if ($get_limits) {
				$lic= @$api->exec($lm['name'].'.license.limits');
				if ($lic['errno'] == 0)
					$lm['current']= $lic['current'];
			}
		}
		$api->smarty->assign('license', $license);
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		return array('html' => $api->smarty->fetch('bl_admin/license/license_form.tpl'));
	}


}}

?>
