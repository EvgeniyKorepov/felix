<?php

namespace bl_billing\settings{
class invoice_type_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign('win_id', $api->win_id());
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		$data2= array();
		$data= $api->exec('bl_billing.invoice_type.get', array('id' =>  $_POST['settings']['id']))['invoice_type'];
		if (!$_POST['settings']['id'])
		{
			foreach($data as $d)
			{
				if ($d['f_active']) {$d['active']= '1';}
				$data2[$d['id']]= $d;
			}
			if ($oper > 0) ksort($data2); else krsort($data2);
			$api->smarty->append('settings', array('data' => $data2), true);
			//
		}
		else
		{
			if ($data['f_active']) {$data['active']= '1';}
			$api->smarty->append('settings', array('data' => $data), true);
		}
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('invoice_algo', 'invoice_autogen_logic'))));
		$api->smarty->assign($api->exec('bl_billing.service_class.get'));
		//
		return array('html' => $api->smarty->fetch('bl_billing/settings/settings_edit.tpl'));
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		$data= $_POST['settings']['data'];
		$data['f_active']= $data['active']?1:0;
		$invoice_type_id= $data['id'];
		//
		$result= $api->exec('bl_billing.invoice_type.set', $data);
		//
		if (!$invoice_type_id) $invoice_type_id= $result['invoice_type']['id'];
		{
			$filename= $_FILES['invoice_template']['tmp_name'];
			if ($filename)
			{
				$file= array();
				// получаем расширение файла и тип данных
				$file['extension']= strtolower(pathinfo($_FILES['invoice_template']['name'], PATHINFO_EXTENSION));
				$file['type']= $_FILES['invoice_template']['type'];
				if ($file['extension'] != 'docx') {throw new \Exception('Error! *.docx files support only.');}
				//
				rename($filename, '/var/lib/felix/bl_billing/invoice_templates/'.$invoice_type_id);
				//
				$api->exec('bl_billing.invoice_type.set', array(
						'id' => $invoice_type_id,
						'template_details' => $file
					)
				);
			}
		}
		//
		return array('data' => $result);
	}

	static function API_download($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$invoice_type_id= intval($_POST['invoice_type_id']);
		//
		if ($invoice_type_id) {
			$invoice_type= $api->exec('bl_billing.invoice_type.get', array('id' => $invoice_type_id))['invoice_type'];
			if ($invoice_type) {
				$file= $invoice_type['template_details'];
				//
				ob_clean();
				header('Content-Type: '.$file['type']);
				header('Content-Disposition: attachment; filename="'.trim($invoice_type['name']).'.'.$file['extension'].'"');
				//
				print file_get_contents('/var/lib/felix/bl_billing/invoice_templates/'.$invoice_type_id);
			}
		}
	}


}}

?>
