<?php


namespace bl_customer_portal{
class restore_password
{
	static function do_restore($api)
	{
		if ($_POST['restore_password'] == '1') {
			@$ip= $_SERVER['REMOTE_ADDR'];
			if ($_POST['recaptcha_code'] != '') {
				$counter= @$api->exec('bl_customer_portal.memcache.get', array('id' => $ip.'_counter'))['data'];
				if ($counter < 10)
				{// число попыток не превышено, добавляем число+1 (указываем время хранения счетчика - время через которое он будет сброшен)
					@$api->exec('bl_customer_portal.memcache.set', array('id' => $ip.'_counter', 'data' => $counter+1, 'live_time' => 300));
					$recaptcha_code= @$api->exec('bl_customer_portal.memcache.get', array('id' => $ip))['data'];
					if ($recaptcha_code == $_POST['recaptcha_code']) {
						// OK, код с картинки совпадает
						$phone= $_POST['phone'];
						if ($phone != '') {
							// оставляем только цифры в номере телефона
							$num_index= preg_replace("/[^0-9]/", '', $phone );
							// ищем абонента по номеру телефона
							$result= @$api->exec('bl_billing.customer_contact.get', array('num_index' => $num_index));
							if ($result['customer_contact']) { // нашли абонента связанного с данным номером
								// проверяем что разрешена отправка уведомлений на данный номер
								$notify= $result['customer_contact'][0]['notify'] - 0;
								if ($notify) {
									// отправка уведомлений на данный номер разрешена
									$customer_id= $result['customer_contact'][0]['customer_id'];
									// запрашиваем логин/пароль для доступа в ЛК
									$result= @$api->exec('bl_customer_portal.account.get', array('customer_id' => $customer_id));
									if ($result['customer_portal_account']) {
										$params= array(
											'login' => $result['customer_portal_account'][0]['login'],
											'password' => $result['customer_portal_account'][0]['password']
										);
										// отправляем логин/пароль в СМС
										$result= @$api->exec('notifier.message.set', array(
											'module_name' => 'bl_customer_portal',
											'customer_id' => $customer_id,
											'num_index' => $num_index,
											'message_type' => 'restore_password',
											'customer_portal_delivery' => false,
											'params' => $params
											));
										if ($result['errno'] == '0') {
											$api->smarty->assign('error', '0'); // СМС успешно поставлена в очередь отправки
										}
										else $api->smarty->assign('error', 'message');
									}
									else $api->smarty->assign('error', 'customer_portal_account');
								}
								else $api->smarty->assign('error', 'phone_notify_disabled');
							}
							else $api->smarty->assign('error', 'customer_contact');
						}
						else $api->smarty->assign('error', 'empty_phone');
					}
					else $api->smarty->assign('error', 'recaptcha_code');
				}
				else $api->smarty->assign('error', 'attempt_limit');
			}
			else $api->smarty->assign('error', 'empty_recaptcha_code');
		}
		else {
		}
		//
		if (isset($_SERVER['RESTORE_PASSWORD_CSS'])) $api->smarty->assign('restore_password_css', $_SERVER['RESTORE_PASSWORD_CSS']);
		if (isset($_SERVER['EXTRA_RESTORE_PASSWORD_CSS'])) $api->smarty->assign('extra_restore_password_css', $_SERVER['EXTRA_RESTORE_PASSWORD_CSS']);
		//
		if (isset($_SERVER['RESTORE_PASSWORD_TPL'])) $api->smarty->display($_SERVER['RESTORE_PASSWORD_TPL']);
		else $api->smarty->display('common/restore_password.tpl');
	}

	static function get_recaptcha($api)
	{
		$recaptcha_id= $_GET['recaptcha'];
		//
		$test_gd_library= get_extension_funcs('gd'); // проверяем - загружена ли библиотека GD
		if (!$test_gd_library) { // библиотека не загружена - выводим 1x1 GIF
			header ("Content-type: image/gif");
			echo base64_decode('R0lGODlhAQABAJAAAP8AAAAAACH5BAUQAAAALAAAAAABAAEAAAICBAEAOw==');
			return;
		}
		//
		$font= \config::$dir_php.'/bl_customer_portal/font.ttf';			//Путь к шрифту
		$width= 300;				//Ширина изображения
		$height= 180;				//Высота изображения
		$font_size= 40;   			//Размер шрифта
		$let_amount= 4;				//Количество символов, которые нужно набрать
		$fon_let_amount= 50;		//Количество символов на фоне
		//
		//набор символов
		$letters= array('a','b','c','d','e','f','g','k','n','s');
		//цвета
		$colors= array('90','110','130','150','170','190','210');
		//
		$src= imagecreatetruecolor($width,$height); //создаем изображение
		$fon= imagecolorallocate($src,255,255,255);		//создаем фон
		imagefill($src,0,0,$fon);						//заливаем изображение фоном
		//
		for($i=0;$i < $fon_let_amount;$i++)			//добавляем на фон буковки
		{
			//случайный цвет
			$color = imagecolorallocatealpha($src,rand(0,255),rand(0,255),rand(0,255),100);
			//случайный символ
			$letter = $letters[rand(0,sizeof($letters)-1)];
			//случайный размер
			$size = rand($font_size-2,$font_size+2);
			imagettftext($src,$size,rand(0,45),
			rand($width*0.1,$width-$width*0.1),
			rand($height*0.2,$height),$color,$font,$letter);
		}

		for($i=0;$i < $let_amount;$i++)		//то же самое для основных букв
		{
			$color = imagecolorallocatealpha($src,$colors[rand(0,sizeof($colors)-1)],
			$colors[rand(0,sizeof($colors)-1)],
			$colors[rand(0,sizeof($colors)-1)],rand(20,40));
			$letter = $letters[rand(0,sizeof($letters)-1)];
			$size = rand($font_size*2-2,$font_size*2+2);
			$x = ($i+2)*$font_size + rand(1,5);		//даем каждому символу случайное смещение
			$y = (($height*2)/3) + rand(0,10);
			$cod[] = $letter;   						//запоминаем код
			imagettftext($src,$size,rand(0,30),$x,$y,$color,$font,$letter);
		}

		$cod = implode('',$cod);					//переводим код в строку

		@$ip= $_SERVER['REMOTE_ADDR'];
		@$api->exec('bl_customer_portal.memcache.set', array('id' => $ip, 'data' => $cod, 'live_time' => 300));

		header ('Content-type: image/png'); 		//выводим готовую картинку
		imagepng($src);
	}

}}

?>
