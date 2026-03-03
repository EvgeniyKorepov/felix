<?php

namespace bl_billing\service{
class service_edit_page
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.GET');
		//
		if ($_POST['component'] == 'service_params')
		{
			$api->smarty->assign($api->exec('bl_billing.service.get', $_POST['service']));
			$service_class= $api->exec('bl_billing.service_class.get', array('id' => $_POST['service']['service_class_id']))['service_class'];
			if ($service_class)
			{
				// получаем информацию о параметрах услуги
				$classname= $service_class['module_name']."\\service_params";
				$funcname= 'API_get';
				$classname::$funcname($api);
				//
				return array('html' => $api->smarty->fetch($service_class['module_name'].'/service_params/service_params.tpl'));
			}
			return array('html' => '');
		}
		//
		$api->smarty->assign($api->exec('bl_billing.service.get', $_POST['service']));
		if ($_POST['tariff_id'])
			$api->smarty->assign($api->exec('bl_billing.service_group.get', array('result' => 'service_group', 'tariff_service_group' => '1')));
		else
			$api->smarty->assign($api->exec('bl_billing.service_group.get'));
		$api->smarty->assign($api->exec('bl_billing.service_class.get', array('loaded' => '1')));
		$api->smarty->assign($api->exec('bl_billing.billing_scheme.get'));
		//
		if ($_POST['service']['id'] != 0)
		{
			// получаем число тарифов с данной услугой
			$tariff_count= count($api->exec('bl_billing.tariff_service.get', array('service_id' => $_POST['service']['id'], 'result' => ''))['service']);
			$api->smarty->assign('tariff_count', $tariff_count);
			//
			if ($_POST['component'] == 'service_tariff_count')
			{
				return array('html' => $api->smarty->fetch('bl_billing/service/service_tariff_count.tpl'));
			}
			//
			//
			$module_name= $api->smarty->getTemplateVars('service')['service_class']['module_name'];
			if ($module_name)
			{
				// получаем информацию о параметрах услуги
				$classname= $module_name."\\service_params";
				$funcname= 'API_get';
				$classname::$funcname($api);
			}
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get',
			array('name' => array('currency', 'service_visibility', 'service_permissions', 'service_period_limit', 'service_auto_attach'))));
		//
		return array('html' => $api->smarty->fetch('bl_billing/service/service_edit_page.tpl'));
	}

	static function API_set($api)
	{
		$service_id= $_POST['service']['id'];
		//
		$service_id
			?$api->require_priv('BL_BILLING.SERVICE.SET')
			:$api->require_priv('BL_BILLING.SERVICE.NEW');
		//
		$result= $api->exec('bl_billing.service.set', $_POST['service']);
		if (!$service_id) $service_id= $result['service']['id'];
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.service.get', array('id' => $service_id))));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.DEL');
		//
		return array('data' => $api->exec('bl_billing.service.del', $_POST['service']));
	}

	static function API_copy($api)
	{
		$api->require_priv('BL_BILLING.SERVICE.NEW');
		//
		$result= $api->exec('bl_billing.service.copy', $_POST['service']);
		//
		return array('data' => array_replace($result, $api->exec('bl_billing.service.get', array('id' => $result['service']['id']))));
	}

}}

?>
