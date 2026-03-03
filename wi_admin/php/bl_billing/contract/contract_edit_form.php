<?php

namespace bl_billing\contract{
class contract_edit_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.CONTRACT.GET');
		//
		$component= $_POST['component'];
		if (!$component)
		{
			$api->smarty->assign($api->exec('bl_billing.contract.get', $_POST['contract']));
			$api->smarty->assign('basic_contract', $api->exec('bl_billing.contract.get', array('customer_id' => '0'))['contract']);
			$api->smarty->assign($api->exec('bl_billing.customer.get', array('result' => 'customer', 'id' => $_POST['contract']['customer_id'])));
			//
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('contract_status'))));
			$api->smarty->assign($api->exec('bl_billing.invoice_type.get'));
		}
		if ($_POST['contract']['id'])
		{
			$pricelist= $api->exec('bl_billing.pricelist.get', array('contract_id' => $_POST['contract']['id']))['pricelist'];
			if ($pricelist)
			{
				$api->smarty->assign('pricelist', $pricelist[0]);
				$api->smarty->assign($api->exec('bl_billing.pricelist_tariff.get', array('pricelist_id' => $pricelist[0]['id'])));
			}
			$api->smarty->assign($api->exec('bl_billing.tariff.get', array('contract_id' => $_POST['contract']['id'])));
			$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => 'currency')));
		}
		if ($component == 'pricelist')
		{
			return array('html' => $api->smarty->fetch('bl_billing/contract/contract_pricelist_table.tpl'));
		}
		//
		return array('html' => $api->smarty->fetch('bl_billing/contract/contract_edit_form.tpl'));
	}

	static function API_set($api)
	{
		$contract_id= $_POST['contract']['id'];
		//
		$contract_id
			?$api->require_priv('BL_BILLING.CONTRACT.SET')
			:$api->require_priv('BL_BILLING.CONTRACT.NEW');
		//
		return array('data' => $api->exec('bl_billing.contract.set', $_POST['contract']));
	}

	static function API_del($api)
	{
		$api->require_priv('BL_BILLING.CONTRACT.DEL');
		//
		return array('data' => $api->exec('bl_billing.contract.del', $_POST['contract']));
	}

	static function API_make_num($api)
	{
		$api->require_priv('BL_BILLING.CONTRACT.GET');
		//
		return array('data' => $api->exec('bl_billing.contract.make_num', array('num_format' => $_POST['num_format'])));
	}

}}

?>
