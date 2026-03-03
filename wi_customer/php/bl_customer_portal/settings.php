<?php

namespace bl_customer_portal{
class settings
{
	// директория размещения загруженных файлов
	const CUSTOMER_DOCUMENT_FILE_DIR=	'/var/lib/felix/bl_billing/customer_document_files/';


	static function API_menu($api)
	{
		return array('html' => $api->smarty->fetch('bl_customer_portal/settings.tpl'));
	}

	static function API_auth($api)
	{
		$method= $_POST['method'];
		switch ($method)
		{
			case 'change':
			{// меняем пароль для входа в ЛК
				$errno= 0;
				$account_id= $api->session->cp_account_id;
				//
				$account= $api->exec('bl_customer_portal.account.get', array('id' => $account_id))['customer_portal_account'];
				//
				if (empty($account)) $errno= -1;
				if (!$errno && $account['password'] != $_POST['old_password']) $errno= 1;
				if (!$errno && $_POST['old_password'] == $_POST['new_password']) $errno= 2;
				if (!$errno && strlen($_POST['new_password']) < 6 ) $errno= 3;
				if (!$errno && strlen($_POST['new_password']) > 26 ) $errno= 4;
				//if (!$errno && preg_match('/[^x00-x7f]/', $_POST['new_password'])) $errno= 7;
				$allowed = "a-zA-Z0-9`~!@#$%^&*()_+-={}|:;<>?,.\/\"\'\\\[\]";
				if (!$errno && !preg_match("/^[$allowed]+$/", $_POST['new_password'])) $errno= 7;
				if (!$errno && !preg_match('/[a-zA-Z]/', $_POST['new_password'])) $errno= 5;
				if (!$errno && !preg_match('/[0-9]/', $_POST['new_password'])) $errno= 6;
				//
				if (!$errno) $api->exec('bl_customer_portal.account.set', array('id' => $account_id, 'password' => $_POST['new_password']));
				//
				$api->smarty->assign('errno', $errno);
				break;
			}
		}
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/settings_auth.tpl'));
	}


	static function API_contract($api)
	{
		$customer_id= $api->session->customer_id;
		//
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';

		// настройки профиля ЛК
		$menu_id= '.support.settings.contract.customer_document_update';
		if ($api->mobile_app) $menu_id= '.settings.contract.customer_document_update';
		$api->smarty->assign('document_update_action', $menu_id);
		//
		$menu_settings= $api->exec('bl_customer_portal.settings.get',
			array(
				'name' => $profile_type,
				'id' => $api->session->profile_id,
				'param' => $menu_id)
			)[$profile_type][$menu_id];
		$api->smarty->assign('menu_settings', $menu_settings);

		// получаем спиок текущих документов абонента
		$customer_document= $api->exec('bl_billing.customer_document.get', array('customer_id' => $customer_id))['customer_document'];
		$result_cd= [];
		foreach ($customer_document as $cd) {
			$cdt= $cd['customer_document_type'];
			//
			switch ($cdt)
			{
				case '1': // Паспорт гражданина РФ
				case '2': // Паспорт иностранного гражданина
				case '4': // Вид на жительство иностранного гражданина
				{
					$result_cd= $cd;
					//
					if ($cd['customer_document_status'] == '0') { // Актуален
						// Нашли действующий документ -> выходим
						break;
					}
				}
			}
		}
		//
		$api->smarty->assign('customer_document', $result_cd);
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_document_type', 'contract_status'))));
		$api->smarty->assign($api->exec('bl_billing.contract.get', array('customer_id' => $customer_id)));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/contract.tpl'));
	}

	static function API_customer_document_update($api)
	{
		$customer_id= $api->session->customer_id;
		//
		$profile_type= 'profile_web_data';
		if ($api->mobile_app) $profile_type= 'profile_app_data';
		//
		// настройки профиля ЛК
		$menu_id= '.support.settings.contract.customer_document_update';
		if ($api->mobile_app) $menu_id= '.settings.contract.customer_document_update';
		$api->smarty->assign('document_update_action', $menu_id);
		//
		$menu_settings= $api->exec('bl_customer_portal.settings.get',
			array(
				'name' => $profile_type,
				'id' => $api->session->profile_id,
				'param' => $menu_id)
			)[$profile_type][$menu_id];
		$api->smarty->assign('menu_settings', $menu_settings);
		//
		//
		$method= $_POST['method'];
		switch ($method)
		{
			case 'customer_document_type':
			{
				// смена типа документа
				break;
			}
			case 'new_document':
			{// добавляем новый документ
				//
				// получаем спиок документов абонента ожидающих проверки
				$customer_document= $api->exec('bl_billing.customer_document.get',
					array('customer_id' => $customer_id, 'customer_document_status' => '2'))['customer_document'];
				// если нет документов ожидающих проверки
				if (!$customer_document) {
					$cd_in= $_POST['cd'];
					$cd_out= ['data' => []];
					//
					$cd_out['id']= '0';
					$cd_out['rebuild_num']= '1';
					$cd_out['customer_document_status']= '2';
					$cd_out['customer_id']= $customer_id;
					$cd_out['customer_document_type']= $cd_in['customer_document_type'];
					$cdt= $cd_out['customer_document_type'];
					$cdt_menu_settings= [];
					if ($cdt && $menu_settings[$cdt]) $cdt_menu_settings= $menu_settings[$cdt];
					$input_mode= '1';
					if ($menu_settings[$cdt]) $input_mode= $menu_settings[$cdt]['input_mode'];
					$input_text= false;
					$input_photo= false;
					$optional_photo= false;
					if ($input_mode == '1' || $input_mode == '3' || $input_mode == '4') $input_text= true;
					if ($input_mode == '2' || $input_mode == '3' || $input_mode == '4') $input_photo= true;
					if ($input_mode == '4') $optional_photo= true; // загрузка фото - не обязательно
					//
					// дополнительная проверка данных
					//
					$ok= true;
					$customer_document_id= 0;
					//
					if ($ok && $cdt_menu_settings['enabled'] != 1) $ok= false;
					//
					if ($ok && $input_text) {
						$fields= array(
							'seriya' => 1, 'nomer' => 1, 'familiya' => 1, 'imya' => 1, 'otchestvo' => 0, 'data_rogdeniya' => 1,
							'kem_vidan' => 1, 'data_vidachi' => 1, 'kod_podrazdeleniya' => 0,
							'propiska_strana' => 1, 'propiska_oblast' => 0, 'propiska_okrug' => 0,
							'propiska_gorod' => 1, 'propiska_ulitsa' => 1, 'propiska_dom' => 1,	'propiska_korpus' => 0, 'propiska_kvartira' => 0
						);
						switch ($cdt)
						{
							case '1': // Паспорт гражданина РФ
							{
								$fields['kod_podrazdeleniya']= 1;
								break;
							}
							case '2': // Паспорт иностранного гражданина
							{
								break;
							}
							case '4': // Вид на жительство иностранного гражданина
							{
								$fields['nomer_resheniya']= 1;
								$fields['data_resheniya']= 1;
								$fields['data_vidachi']= 1;
								$fields['deistvitelen_po']= 0;
								$fields['mesto_rogdeniya']= 0;
								break;
							}
						}
						foreach ($fields as $f => $required) {
							//
							$cd_out['data'][$f]= trim($cd_in[$f]);
							//
							if ($required && $cd_out['data'][$f] == '') {$ok= false; break;}
							//
						}
					}
					//
					//
					if ($ok && $input_text && $cdt == '1' && $cdt_menu_settings['autocheck'] == '1' && $cdt_menu_settings['stop_on_autocheck_fail'] == '1') {
						// выполняем автоматическую проверку
						$result= $api->exec('bl_billing.customer_document.check', $cd_out['data']);
						if ($result['status'] == '1') {
							$cd_out['autocheck_status']= '1'; // автоматическая проверка прошла - документ действует
						}
						else {
							$api->smarty->assign('customer_document_errstr', $result['name']);
							$ok= false; // автоматическая проверка не прошла
						}
					}
					if ($ok && $input_photo && !$optional_photo) {
						// проверяем что требуемые файлы переданы (если загрузка фото документов обязательна)
						foreach (array('1', '2') as $file_index) {
							$file= $_FILES['customer_document_file_'.$file_index];
							if ($ok && !$file) $ok= false;
							if ($ok && !$file['tmp_name']) $ok= false;
							if ($ok && $file['error']) $ok= false;
						}
					}
					if ($ok) {// добавляем данные документа
						//
						if ($input_mode == '2') {// загружаются только фото
							$cd_out['rebuild_num']= '0';
							$cd_out['num']= '-';
						}
						//
						$result= $api->exec('bl_billing.customer_document.set', $cd_out);
						$customer_document_id= $result['customer_document']['id'];
						if (!$customer_document_id) $ok= false;
						if ($ok && $input_photo) {
							// добавляем файлы к документу
							foreach (array('1' => 'Первая страница', '2' => 'Регистрация') as $file_index => $name) {
								$file= $_FILES['customer_document_file_'.$file_index];
								if ($file && $file['tmp_name'] && !$file['error']) {
									$filename= end(explode('/', $file['name']));
									//
									$tmp_filename_= self::CUSTOMER_DOCUMENT_FILE_DIR.'temp.'.time();
									//
									rename($file['tmp_name'], $tmp_filename_);
									//
									$api->exec('bl_billing.customer_document_file.set', array(
										'id' => '0',
										'customer_document_id' => $customer_document_id,
										'tmp_filename' => $tmp_filename_,
										'filename' => $filename,
										'name' => $name,
										'mime_type' => $file['type'],
										'size' => $file['size']
									));
								}
							}
						}
					}
					if ($ok && $input_text && $cdt == '1' && $cdt_menu_settings['autocheck'] == '1' && $cdt_menu_settings['stop_on_autocheck_fail'] != '1') {
						$api->exec('bl_billing.customer_document.check', array('id' => $customer_document_id));
						// не выдаем ошибку если автоматическая проверка не прошла
					}
					//
					if (!$ok) {
						// ошибка ввода данных
						$api->smarty->assign('customer_document_error', '1');
					}
					//
					//
				}
				//
				break;
			}
		}
		//
		// получаем спиок документов абонента ожидающих проверки
		$customer_document= $api->exec('bl_billing.customer_document.get',
			array('customer_id' => $customer_id, 'customer_document_status' => '2'))['customer_document'];
		if ($customer_document) {
			$api->smarty->assign('customer_document', $customer_document[0]);
		}
		//
		$api->smarty->assign($api->exec('bl_billing.settings.get', array('name' => array('customer_document_type'))));
		//
		return array('html' => $api->smarty->fetch('bl_customer_portal/customer_document_update.tpl'));
	}

}}

?>
