<!DOCTYPE html>
<html lang="ru">
	<head>
		<title>Личный кабинет - восстановление логина/пароля</title>

		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
		<meta http-equiv="x-ua-compatible" content="ie=edge">

		<link rel="stylesheet" href="/templates/common/lib/bootstrap/css/bootstrap.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/regular.min.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/solid.min.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/fontawesome.min.css">
		<link rel="stylesheet" href="/templates/{if $restore_password_css}{$main_css}{else}common/css/restore_password.css{/if}">
		{if $extra_restore_password_css}<link rel="stylesheet" href="/templates/{$extra_restore_password_css}">{/if}

	</head>


	<body>

		<div class="container">
			<div class="customer-portal-header">
				<h2>Личный кабинет</h2>
			</div>

			<form name="fm_restore_password" action="" method="post">
				<input type="hidden" name="action_id" value="{if $error != '0'}RESTORE_PASSWORD{/if}" >
				<input type="hidden" name="restore_password" value="1" >

				<div class="row">
					<div class="cell col-lg-12">
						<div class="page-header">
							<h1>Восстановление логина/пароля</h1>
						</div>
						{if $error == '0' && $action_id == 'RESTORE_PASSWORD'}
						<div class="success_form">
							<div class="success_message">
								<p><i class="fas fa-check-circle"></i><span>Логин/пароль для доступа в Личный кабинет  успешно отправлены на указанный номер телефона.</span></p>
							</div>
						</div>
						<div class="success_form_panel">
							<button name="btn_back" type="submit" class="btn btn-secondary btn-wide">На форму входа</button>
						</div>

						{else}
						<div class="error-message" {if $error} style="display:block"{/if}>
							<i class="fa fa-exclamation-triangle" style="margin-right:8px"></i>
							{if $error == 'empty_recaptcha_code'}
							Необходимо ввести код с картинки.
							{else if $error == 'attempt_limit'}
							Превышено максимальное число попыток. Попробуйте позже.
							{else if $error == 'recaptcha_code'}
							Неверно введен код с картинки.
							{else if $error == 'empty_phone'}
							Не указан номер телефона.
							{else if $error == 'customer_contact'}
							Указанный номер телефона не привязан к учетной записи.
							{else if $error == 'customer_portal_account'}
							Не найдены параметры доступа.
							{else if $error == 'phone_notify_disabled'}
							Отправка СМС на указанный номер телефона запрещена. Обратитесь в техническую поддержку.
							{else if $error == 'message'}
							Возникла ошибка при отправке СМС.
							{/if}
						</div>
						<div class="form">
							<div class="row">
								<div class="col-md-offset-3 col-sm-offset-4 col-sm-4">
									<div class="reload_recaptcha hidden-sm-down">
										<a class="btn-link reload_recaptcha_link"><i class="fa fa-sync-alt" style="padding-right:8px"></i><span>Другая картинка</span></a>
									</div>
									<div class="reload_recaptcha reload_recaptcha_mobile hidden-md-up">
										<a class="btn-link reload_recaptcha_link"><i class="fa fa-sync-alt" style="padding-right:8px"></i></a>
									</div>

									<img name="recaptcha" src="/?recaptcha=1" style="height:180px">
								</div>
							</div>

							<div class="form-group form-group-lg row">
								<label class="col-md-3 col-sm-4 form-control-label">Введите код с картинки<sup>*</sup></label>
								<div class="col-lg-4 col-md-6 col-sm-7" >
									<input name="recaptcha_code" type="text" class="form-control" value="{$recaptcha_code}">
								</div>
							</div>
							<div class="form-group form-group-lg row">
								<label class="col-md-3 col-sm-4 form-control-label">Введите номер телефона<sup>*</sup></label>
								<div class="col-lg-4 col-md-6 col-sm-7">
									<input name="phone" type="text" class="form-control" format="+7 (999) 9999999" value="{$phone}">
								</div>
							</div>
							<div class="form-group form-group-lg row">
								<div class="col-md-offset-3 col-sm-offset-4 col-sm-8">
									<i class="fa fa-info-circle" style="color: #3281e7;
font-size: 1.2rem;
padding-right: 8px;
font-weight: bold;"></i>Номер телефона должен быть привязан к Вашей учетной записи
								</div>
							</div>

							<div class="row">
								<div class="col-md-offset-3 col-sm-offset-4 col-sm-4">
									<button name="btn_restore_password" type="button" class="btn btn-wide btn-primary" style="margin:30px 0 15px 0">Продолжить</button>
								</div>
							</div>

						</div>
						{/if}
					</div>
				</div>

			</form>	

			

			<div class="customer-portal-footer">
				<a>&copy; 2025 Надежные Сетевые Решения</a>
			</div>

		</div>


		<script src="/templates/common/lib/jquery/jquery.min.js"></script>
		<script src="/templates/common/lib/bootstrap/js/tether.min.js"></script>
		<script src="/templates/common/lib/bootstrap/js/bootstrap.js"></script>
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/common/restore_password.js"></script>

	</body>

</html>

