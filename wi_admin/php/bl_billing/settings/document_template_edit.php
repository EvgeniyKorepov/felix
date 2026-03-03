<?php

namespace bl_billing\settings{
class document_template_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('bl_billing.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		//
		return array('html' => $api->smarty->fetch('bl_billing/settings/settings_edit.tpl'));
	}

	static function API_download($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$contract_template_id= intval($_POST['contract_template_id']);
		//
		if ($contract_template_id) {
			$contract_template= $api->exec('bl_billing.settings.get', array('name' => 'contract_template', 'id' => $contract_template_id))['contract_template'];
			$file= $contract_template['file'];
			//
			ob_clean();
			header('Content-Type: '.$file['type']);
			header('Content-Disposition: attachment; filename="'.trim($contract_template['name']).'.'.$file['extension'].'"');
			//
			print file_get_contents('/var/lib/felix/bl_billing/contract_templates/'.$contract_template_id);
		}
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('bl_billing.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('bl_billing.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		//
		switch ($_POST['settings']['name'])
		{
			case 'contract_template':
			{
				$settings_id= $_POST['settings']['id'];
				if ($settings_id)
				{
					$contract_template= $api->exec('bl_billing.settings.get', array('name' => 'contract_template', 'id' => $settings_id))['contract_template'];
					$_POST['settings']['data']['file']= $contract_template['file'];
				}
			}
		}
		//
		$result= $api->exec('bl_billing.settings.set', $_POST['settings']);
		//
		switch ($_POST['settings']['name'])
		{
			case 'contract_template':
			{
				$settings_id= $_POST['settings']['id'];
				if (!$settings_id) $settings_id= $result['contract_template']['id'];
				{
					$filename= $_FILES['contract_template']['tmp_name'];
					if ($filename)
					{
						$file= array();
						// получаем расширение файла и тип данных
						$file['extension']= strtolower(pathinfo($_FILES['contract_template']['name'], PATHINFO_EXTENSION));
						$file['type']= $_FILES['contract_template']['type'];
						if ($file['extension'] != 'docx') {throw new \Exception('Error! *.docx files support only.');}
						//
						rename($filename, '/var/lib/felix/bl_billing/contract_templates/'.$settings_id);
						//
						$api->exec('bl_billing.settings.set', array(
								'name' => $_POST['settings']['name'],
								'id' => $settings_id,
								'param' => 'file',
								'data' => $file
							)
						);
					}
				}
				break;
			}
		}
		//
		return array('data' => $result);
	}

}}

?>
