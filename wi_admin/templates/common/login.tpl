<!DOCTYPE html>
<html lang="ru">
  <head>
	<meta charset="utf-8">
	<meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no">
	<meta http-equiv="x-ua-compatible" content="ie=edge">


	<title>OSS/BSS Felix - Авторизация</title>
    <link href="/templates/common/lib/bootstrap/css/bootstrap.css" rel="stylesheet">

<!-- favicon -->
	<link rel="apple-touch-icon" sizes="180x180" href="/templates/common/css/favicon/apple-touch-icon.png">
	<link rel="icon" type="image/png" sizes="32x32" href="/templates/common/css/favicon/favicon-32x32.png">
	<link rel="icon" type="image/png" sizes="16x16" href="/templates/common/css/favicon/favicon-16x16.png">
	<link rel="manifest" href="/templates/common/css/favicon/site.webmanifest">	  
	  
    {literal}
    <style type="text/css">
		html, body{
			height:100%;
			width:100%;
			margin:0;
			padding:0;
			background: url("/templates/common/css/login_bg.jpg");
			background-size: cover;
		}
		.container {
			position:absolute;
			left: 0px;
			bottom:200px;
			margin:0;
			padding:0;
			width:100%;
			height:300px;
		}
		.row {
			margin:0;
		}
		.btn {
			background-color:#a8a8a8;
			color:#ffffff;
			width: 125px;
			margin-top:10px;
			border-radius: 2px;
		}
		.btn:hover, .btn:focus, .btn.focus {
			background-color:#999;
			color:#ffffff;
		}
		.form-horizontal .checkbox {
			padding-top: 17px;
			margin-left: -14px;
		}
		.login-frame {
			width:100%;
		}
		.login-form	{
			width:550px;
			margin-top:80px;
			margin-left:70px;
		}
		@media (max-width: 1200px) {
			.login-form	{
				margin-top:60px;
				margin-left: 0;
			}
		}
		.login-img-md {
			background: url("/templates/common/css/login_img.png?3.4");
			background-position:left;
			background-repeat:no-repeat;
			width:512px;
			height:296px;
		}
		.login-img-sm {
			background: url("/templates/common/css/login_img.png?3.4");
			background-position: -5px -75px;
			background-repeat:no-repeat;
			width:512px;
			height:200px;
		}
		.login_error {
			background: url("/templates/common/css/login_error.png");
			background-repeat: no-repeat;
			background-position: 5px;
			background-color: rgba(255, 0, 0, .17);
			padding: 10px 10px 10px 50px;
			margin-top: -60px;
			position: absolute;
			left: 180px;
			min-width: 277px;
			white-space: nowrap;
		}
		.login_ext_auth {
			background: url("/templates/common/css/login_info.png");
			background-repeat: no-repeat;
			background-position: 5px;
			background-color: rgba(149, 220, 255, 0.17);
			padding: 10px 10px 10px 50px;
			margin-top: -60px;
			position: absolute;
			left: 180px;
			min-width: 277px;
		}
		.form-control:focus, input:focus {
			box-shadow: inset 0 1px 1px rgba(102, 175, 233, 0.2); !important;
			-webkit-box-shadow: inset 0 1px 1px rgba(102, 175, 233, 0.2); !important;
		}
		.copyright {
			position:absolute;
			bottom:0;
			left:5px;
			padding: 10px;
			font-size:13px;
			font-family: Segoe, 'Segoe UI', 'DejaVu Sans', 'Trebuchet MS', Verdana, sans-serif;
		}
		.version_number {
			position:absolute;
			bottom:0;
			right:15px;
			padding: 10px;
			font-size:13px;
			font-family: Segoe, 'Segoe UI', 'DejaVu Sans', 'Trebuchet MS', Verdana, sans-serif;
		}
		</style>

	{/literal}

	</head>
	<body>
		<div class="container">
			<div class="login-frame">
				<div class="row">
					<div class="col-sm-12 login-img-sm visible-sm-block visible-xs-block"></div>
					<div class="clearfix visible-sm-block visible-xs-block"></div>
					<div class="col-sm-12 col-md-5 login-form">
						<form name="fm_hidden" method="post">
							<input type="hidden" name="action_id" value="AUTH">
							<input type="hidden" name="login" >
							<input type="hidden" name="password" >
							<input type="hidden" name="code" >
						</form>
						<form name="fm_auth" class="form-horizontal" role="form" method="post">
							<input type="hidden" name="action_id" value="AUTH">
							{if $auth_error}
								{if $auth_error == 100}
									<div class="login_ext_auth">
										Код доступа выслан в СМС
									</div>
								{else}
									<div class="login_error">
										{if $auth_error == 255}Сервер недоступен
										{else if $auth_error >= 1 && $auth_error <= 3}Неправильный логин или пароль
										{else if $auth_error == 13}Превышено максимальное число попыток. Попробуйте позже
										{else if $auth_error == 101}Неправильный код
										{else if $auth_error == 102}Код доступа устарел
										{else}Ошибка авторизации
										{/if}
									</div>
								{/if}
							{/if}
							<div class="form-group">		
								<label for="input_login" class="col-xs-4 control-label"></label>
								<div class="input-group col-xs-6">
									<span class="input-group-addon"><span class="glyphicon glyphicon-user"></span></span>
									<input name="login" type="text" class="form-control" id="input_login" placeholder="введите логин" value="{$login}">
								</div>
							</div>
			
							<div class="form-group">
								<label for="input_password" class="col-xs-4 control-label"></label>
								<div class="input-group col-xs-6">
									<span class="input-group-addon"><span class="glyphicon glyphicon-lock"></span></span>
									<input name="password" type="password" class="form-control" id="input_password" placeholder="введите пароль" onKeyPress="on_keypress(event);">
								</div>
							</div>
							
							{if $auth_error == 100 || $auth_error == 101}
							<div class="form-group">
								<label for="input_code" class="col-xs-4 control-label"></label>
								<div class="input-group col-xs-6">
									<span class="input-group-addon"><span class="glyphicon glyphicon-check"></span></span>
									<input name="code" type="password" class="form-control" id="input_code" placeholder="введите код из СМС" onKeyPress="on_keypress(event);">
								</div>
							</div>
							{/if}
							
							<div class="form-group">
								<div class="col-xs-3 col-xs-offset-4">
									<div class="checkbox">
										<label><input name="remember" type="checkbox" value="1">Запомнить</label>
									</div>
								</div>
								<div class="input-group col-xs-3">
									<button name="bt_submit" onclick="on_submit();" type="button" class="btn pull-right">Войти</button>
								</div>
							</div>
						</form>
					</div>
					<div class="col-md-6 login-img-md visible-md-block visible-lg-block"></div>
				</div>
			</div>
		</div>

		<div class="copyright">
			Copyright © 2011-2025 - ООО «Надежные Сетевые Решения»
		</div>
		<div class="version_number">
			Номер сборки: <span class="build-number">3.4.1-17</span>
		</div>
		
		<script src="/templates/common/lib/jquery/jquery.min.js"></script>
		<script src="/templates/common/lib/bootstrap/js/bootstrap.min.js"></script>
		<script>
			{literal}
			function on_keypress(event)
			{
				if ((event.which || event.keyCode) == 13) on_submit();
			}

			function on_submit()
			{
				if ($('[name="remember"]').prop('checked'))
				{
					$('[name="fm_auth"]').submit();
				}
				else
				{
					var fm= $('[name="fm_hidden"]');
					$('[name="login"]', fm).val($('#input_login').val());
					$('[name="password"]', fm).val($('#input_password').val());
					if ($('#input_code').length)
						$('[name="code"]', fm).val($('#input_code').val());
					fm.submit();
				}
			}
			// фокус на поле ввода логина
			//$('input[name="login"][type="text"]').focus();
			//
			{/literal}

			{if $auth_error != 100}{literal}setTimeout(function() { $('.login_error').fadeOut(1000) }, 2000);{/literal}
			{else}{literal}setTimeout(function() { $('.login_ext_auth').fadeOut(1000) }, 2000);{/literal}{/if}

		</script>
	</body>
</html>
