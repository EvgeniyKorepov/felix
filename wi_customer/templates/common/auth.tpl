<!DOCTYPE html>
<html lang="ru">
	<head>
		<title>Вход &mdash; Личный кабинет</title>

		<meta charset="utf-8">
		<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
		<meta http-equiv="x-ua-compatible" content="ie=edge">

		<link rel="stylesheet" href="/templates/common/lib/bootstrap/css/bootstrap.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/regular.min.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/fontawesome.min.css">
		<link rel="stylesheet" href="/templates/{if $auth_css}{$auth_css}{else}common/css/auth.css{/if}">
		{if $extra_auth_css}<link rel="stylesheet" href="/templates/{$extra_auth_css}">{/if}

	</head>

	<body>
		<div class="container">
			<div class="main-container">
				<div class="row">
					<div class="cell col-xs-12 login-header">
						<h2>Личный кабинет</h2>
					</div>
				</div>
				<div class="row login-container">
						<div class="cell {if $mobile_app_links}col-lg-7 col-md-7{else}col-lg-8 col-md-8{/if} login-error-message"{if $errno} style="display:block;"{/if}							 
							 >
							<div class="row">
							<i class="fa fa-exclamation-triangle"></i>
							{if $err_login_password}
							Неправильный логин или пароль
							{else if $errno == -101}
							Ошибка конфигурации сервера
							{else if $errno == -102}
							Внутренняя ошибка сервера
							{else}
							Сервер временно недоступен
							{/if}
							</div>
						</div>
						<div class="cell {if $mobile_app_links}col-lg-7 col-md-7{else}col-lg-8 col-md-8{/if}">
							<div class="row login-form">
								<div class="cell col-sm-12 login-form-header">
									<h1>Вход</h1>
								</div>
								<div class="cell col-lg-6 col-md-9 col-sm-12 form">
								<form action="" method="post" class="">
									<input type="hidden" name="action_id" value="AUTH" >
									<fieldset class="form-group col-sm-12 nopadding">
										<label>Логин</label>
										<input name="login" type="text" class="form-control" value="{$login}" placeholder="введите логин" >
									</fieldset>
									<fieldset class="form-group col-sm-12 nopadding">
										<label>Пароль</label>
										<input name="password" type="password" class="form-control" value="{$password}" placeholder="введите пароль" >
										<button type="button" onclick="document.forms[0].action_id.value='RESTORE_PASSWORD';document.forms[0].submit();" class="password-restore-link btn-link" {if $restore_password == ""}style="visibility: hidden"{/if} value="1">Восстановить логин/пароль</button>
									</fieldset>
									<div class="col-sm-12 nopadding">
										<button name="btn_submit" type="submit" class="btn login-form-submit">Войти</button>
									</div>
								</form>
								</div>
								<div class="cell col-sm-12 nopadding">
									<h4 class="login-info-link collapsed" data-toggle="collapse" href="#login-info-frame" aria-expanded="false">Для чего мне нужен Личный кабинет ? <i class="fa fa-angle fa-lg" style="margin-left:0.2em;float:right;"></i></h4>
								</div>
							</div>
							<div class="row collapse" id="login-info-frame">
								<div class="cell col-sm-12 login-info">
									<p>С помощью Личного кабинета вы сможете:</p>
									<ul>
										<li>Пополнить счёт и контролировать расходы;</li>
										<li>Выбрать подходящий тарифный план;</li>
										<li>Управлять дополнительными услугами;</li>
										<li>Работать комфортно с любого устройства.</li>
									</ul>

								</div> 
							</div>
						</div>
						{if $mobile_app_links}
						<div class="cell {if $mobile_app_links}col-lg-5 col-md-5{else}col-lg-4 col-md-4{/if} col-sm-12 login-banner">
							<div class="row">
								<div class="cell col-sm-12">
									<h4 class="hidden-xs-down" style="padding:15px;text-align:center">Мобильное приложение Felix Lite</h4>
									<h5 class="hidden-sm-up" style="padding:15px;text-align:center;font-weight:bold">Мобильное приложение Felix Lite</h5>
								</div>
							</div>
							<div class="row">
								<div class="cell col-lg-7 col-md-12">
									<div class="row">
										<div class="cell col-sm-12">
											<div class="login-banner-text" style="padding:15px;padding-top:0">Для входа в мобильное приложение используйте Логин и Пароль от Личного Кабинета.</div>
											<div class="login-banner-text" style="padding:0 15px;">В поле URL введите:</div>
											<div class="login-banner-text" style="text-align: center;font-size: 1.4rem;font-weight: bold;">{if $mobile_app_url == ''}lk.example.net{else}{$mobile_app_url}{/if}</div>
										</div>
									</div>
									<div class="row hidden-sm-down">
										<div class="cell col-sm-12">
											<div class="login-banner-text" style="padding:15px;">Скачайте и установите по QR</div>
										</div>
										<div class="cell col-sm-5">
											<div style="padding: 0 25px 25px;"><a href="https://apps.apple.com/ru/app/felix-lite/id6752895941"><img src="/templates/common/css/app-store-icon.png" style="width: 100%;"></a></div>
											<div style="padding: 0 25px 25px;"><a href="https://play.google.com/store/apps/details?id=ru.felix3.felix3lite"><img src="/templates/common/css/google-play-icon.png" style="width: 100%;"></a></div>
										</div>
										<div class="cell col-sm-6">
											<!--a href="https://www.felix-billing.ru/felix-lite"--><img src="/templates/common/css/universal-qr.png" style="width: 100%;"><!--/a-->
										</div>
									</div>
									
									<div class="row hidden-md-up" style="padding: 15px 0">
										<div class="cell col-xs-12">
											<div class="login-banner-text" style="padding:15px;">Скачайте из магазина приложений</div>
										</div>

										<div class="cell col-sm-3 col-xs-2"></div>
										<div class="cell col-sm-6 col-xs-8">
											<a name="app-store-banner" href="https://apps.apple.com/ru/app/felix-lite/id6752895941"><img src="/templates/common/css/app-store-banner.png" style="width: 100%;"></a>
											<a name="google-play-banner" href="https://play.google.com/store/apps/details?id=ru.felix3.felix3lite"><img src="/templates/common/css/google-play-banner.png" style="width: 100%;"></a>
										</div>
										<div class="cell col-sm-3 col-xs-2"></div>
									</div>

								</div>
								<div class="cell col-md-5 hidden-md-down" >
									<img src="/templates/common/css/mobile-app-banner.png" style="width: 100%;">
								</div>
								

							</div>
						</div>
						{/if}
						<div class="cell col-lg-8 col-md-8 col-xs-12">
							<div class="login-footer">
								<a>&copy; 2025 Надежные Сетевые Решения</a>
							</div>
						</div>

				</div>
			</div>
		</div>

		<script src="/templates/common/lib/jquery/jquery.min.js"></script>
		<script src="/templates/common/lib/bootstrap/js/tether.min.js"></script>
		<script src="/templates/common/lib/bootstrap/js/bootstrap.js"></script>
		<!--script language="javascript">
			$('[name="login"],[name="password"]').on('input', function(){
				$('[name="btn_submit"]').prop('disabled', 
					!($('[name="login"]').val().length && $('[name="password"]').val().length));
			}).trigger('input');
		</script-->
		{if $mobile_app_links}{literal}
		<script language="javascript">
		var isMobile= {
			Android: function() {
				return navigator.userAgent.match(/Android/i);
			},
			iOS: function() {
				return navigator.userAgent.match(/iPhone|iPad|iPod/i);
			}
		};

		if (isMobile.Android()) {
        	$('[name="app-store-banner"]').css('display', 'none');
    	}
		else if(isMobile.iOS())
		{
			$('[name="google-play-banner"]').css('display', 'none');
		}
		</script>
		{/literal}{/if}
	</body>

</html>
