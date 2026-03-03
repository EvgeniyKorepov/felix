<?php

namespace pm_bank_statement{
class bank_statement_form
{
	static function API_get($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.SET');
		//
		$format_id= $_POST['format_id'];
		//
		if ($format_id) {
			$tmp_dir= '/var/lib/felix/pm_bank_statement/temp';
			$tmp_filename= $tmp_dir.'/'.uniqid();
			// перемещаем файл банковской выписки
			rename($_FILES['bank_statement']['tmp_name'], $tmp_filename);
			$api->smarty->assign($api->exec('pm_bank_statement.bank_statement.load',
				array('format_id' => $format_id, 'filename' => $tmp_filename, 'link_with_customer' => '1')));
			unlink($tmp_filename);
			//
			$api->smarty->assign($api->exec('pm_bank_statement.settings.get', array('name' => 'format', 'id' => $format_id)));
			//
			return array('html' => $api->smarty->fetch('pm_bank_statement/bank_statement_form.tpl'));
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_BILLING.PAYMENT.SET');
		//
		return array('data' => $api->exec('bl_billing.payment.set', array('payment' => $_POST['payment'])));
	}

}}

?>
