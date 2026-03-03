<?php

namespace bl_oms\settings{
class document_template_edit
{
	static function API_get($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$api->smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'priv_2', 'id' => $_POST['id'])));
		//
		$data= $api->exec('bl_oms.settings.get', $_POST['settings'])[$_POST['settings']['name']];
		if ($data) ksort($data);
		$api->smarty->append('settings', array('data' => $data), true);
		//
		//
		return array('html' => $api->smarty->fetch('bl_oms/settings/settings_edit.tpl'));
	}

	static function API_download($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.GET');
		//
		$work_order_template_id= intval($_POST['work_order_template_id']);
		$work_order_template= $api->exec('bl_oms.settings.get', array('name' => 'work_order_template', 'id' => $work_order_template_id))['work_order_template'];
		$file= $work_order_template['file'];
		//
		ob_clean();
		header('Content-Type: '.$file['type']);
		header('Content-Disposition: attachment; filename="'.trim($work_order_template['name']).'.'.$file['extension'].'"');
		//
		print file_get_contents('/var/lib/felix/bl_oms/work_order_templates/'.$work_order_template_id);
	}

	static function API_set($api)
	{
		$api->require_priv('BL_ADMIN.SETTINGS.SET');
		//
		if ($_POST['settings']['data']['default'] == '1')
		{// сбрасываем флаги "по умолчанию" у всех элементов группы
			$name= $_POST['settings']['name'];
			$data= $api->exec('bl_oms.settings.get', array('name' => $name))[$name];
			foreach ($data as $id => $d)
			{
				$api->exec('bl_oms.settings.set', array('name' => $name, 'id' => $id, 'param' => 'default', 'data' => ''));
			}
		}
		//
		switch ($_POST['settings']['name'])
		{
			case 'work_order_template':
			{
				$settings_id= $_POST['settings']['id'];
				if ($settings_id)
				{
					$work_order_template= $api->exec('bl_oms.settings.get', array('name' => 'work_order_template', 'id' => $settings_id))['work_order_template'];
					$_POST['settings']['data']['file']= $work_order_template['file'];
				}
			}
		}
		//
		$result= $api->exec('bl_oms.settings.set', $_POST['settings']);
		//
		switch ($_POST['settings']['name'])
		{
			case 'work_order_template':
			{
				$settings_id= $_POST['settings']['id'];
				if (!$settings_id) $settings_id= $result['work_order_template']['id'];
				{
					$filename= $_FILES['work_order_template']['tmp_name'];
					if ($filename)
					{
						$file= array();
						// получаем расширение файла и тип данных
						$file['extension']= strtolower(pathinfo($_FILES['work_order_template']['name'], PATHINFO_EXTENSION));
						$file['type']= $_FILES['work_order_template']['type'];
						if ($file['extension'] != 'docx') {throw new \Exception('Error! *.docx files support only.');}
						//
						rename($filename, '/var/lib/felix/bl_oms/work_order_templates/'.$settings_id);
						//
						$api->exec('bl_oms.settings.set', array(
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
