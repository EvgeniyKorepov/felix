<?php

require_once 'libapi.php';

function main()
{
	if ($_POST['action_id'] == 'API') {
		$api= new c_api(); $api->handle();
	}
	else {
		//
		$smarty= new Smarty();
		$smarty->setTemplateDir(config::$dir_templates);
		$smarty->setCompileDir(config::$dir_templates_c);
		//
		$api= new c_api();
		if (!$api->auth())
		{
			if ($_POST['action_id'] == 'AUTH')
			{
				$smarty->assign('auth_error', $api->auth_error);
				$smarty->assign('auth_errno', $api->auth_errno);
				$smarty->assign('login', $_POST['login']);
			}
			$smarty->display('common/login.tpl');
		}
		else
		{
			$extention= array('js', 'css');
			foreach($extention as $e)
			{
				// формируем список подключаемых файлов заданного типа
				$files= config::rglob(config::$dir_templates.'/*.'.$e);
				foreach ($files as &$f)
				{
					if (strpos($f, '/common/') !== false) // не подключаем файлы из директории /common
					{
						$f= '';
						continue;
					}
					$f= str_replace(config::$dir_root, '', $f);
				}
				unset($f);
				$smarty->assign($e.'_files', $files);
			}
			// добавляем настройки веб интерфейса
			$smarty->assign($api->exec('bl_admin.settings.get', array('name' => 'web_interface', 'id' => '1')));
			$smarty->assign($api->exec('bl_admin.product_info.get'));
			//
			$smarty->display('common/main.tpl');
		}
	}
}

main();

?>
