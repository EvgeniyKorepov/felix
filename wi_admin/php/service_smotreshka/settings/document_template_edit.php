<?php

namespace service_smotreshka\settings{
class document_template_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('service_smotreshka.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		//
		return array('html' => $api->smarty->fetch('service_smotreshka/settings/settings_edit.tpl'));
	}

	static function API_download($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$document_template_id= intval($_POST['document_template_id']);
		$document_template= $api->exec('service_smotreshka.settings.get', array('name' => 'document_template', 'id' => $document_template_id))['document_template'];
		$file= $document_template['file'];
		//
		ob_clean();
		header('Content-Type: '.$file['type']);
		header('Content-Disposition: attachment; filename="'.trim($document_template['name']).'.'.$file['extension'].'"');
		//
		print file_get_contents('/var/lib/felix/service_smotreshka/document_templates/'.$document_template_id);
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('service_smotreshka.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('service_smotreshka.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		//
		switch ($_POST['settings']['name'])
		{
			case 'document_template':
			{
				$settings_id= $_POST['settings']['id'];
				if ($settings_id)
				{
					$document_template= $api->exec('service_smotreshka.settings.get', array('name' => 'document_template', 'id' => $settings_id))['document_template'];
					$_POST['settings']['data']['file']= $document_template['file'];
				}
			}
		}
		//
		$result= $api->exec('service_smotreshka.settings.set', $_POST['settings']);
		//
		switch ($_POST['settings']['name'])
		{
			case 'document_template':
			{
				$settings_id= $_POST['settings']['id'];
				if (!$settings_id) $settings_id= $result['document_template']['id'];
				{
					$filename= $_FILES['document_template']['tmp_name'];
					if ($filename)
					{
						$file= array();
						// получаем расширение файла и тип данных
						$file['extension']= strtolower(pathinfo($_FILES['document_template']['name'], PATHINFO_EXTENSION));
						$file['type']= $_FILES['document_template']['type'];
						if ($file['extension'] != 'docx' && $file['extension'] != 'csv')
							{throw new \Exception('Error! *.docx and *.csv files support only.');}
						//
						rename($filename, '/var/lib/felix/service_smotreshka/document_templates/'.$settings_id);
						//
						$api->exec('service_smotreshka.settings.set', array(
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
