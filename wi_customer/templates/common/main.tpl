<!DOCTYPE html> <!-- главный шаблон -->
<html lang="ru">
	<head>
		<title>Личный кабинет</title>

		<meta charset="utf-8">
		{if $mobile_app}
		<meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
		{else}
		<meta name="viewport" content="width=device-width, initial-scale=1.0, shrink-to-fit=no">
		{/if}
		<meta http-equiv="x-ua-compatible" content="ie=edge">

		{if $mobile_app}
			<link rel="icon" href="data:," />
		{/if}

		<link rel="stylesheet" href="/templates/common/lib/bootstrap/css/bootstrap.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/regular.min.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/solid.min.css">
		<link rel="stylesheet" href="/templates/common/lib/font-awesome/css/fontawesome.min.css">
		{if $mobile_app}
			<link rel="stylesheet" href="/templates/{if $m_main_css}{$m_main_css}{else}common/css/m_main.css{/if}">
			{if $extra_m_main_css}<link rel="stylesheet" href="/templates/{$extra_m_main_css}">{/if}
		{else}
			<link rel="stylesheet" href="/templates/{if $main_css}{$main_css}{else}common/css/main.css{/if}">
			{if $extra_main_css}<link rel="stylesheet" href="/templates/{$extra_main_css}">{/if}
		{/if}

		{block name=css}{/block}

	</head>

	<body>
		<form name="fm_main" action="" method="post" mobile_app="{$mobile_app}" >
			<input name="action_id" type="hidden" value="" >
		</form>

		{if $mobile_app}
			<div class="mobile_page">
				{block name=page}{/block}
			</div>
		{else}
			<div class="container">
				<div class="customer-portal-header">
					<h2 onclick="">Личный кабинет</h2>
					<div class="customer-portal-header-menu">
						<div id="customer_menu" data-toggle="dropdown">
							<a class="customer-name"><i class="fa fa-user"></i> {$session->customer.name}</a>
						</div>
						{if $session->menu.group}
						<div class="dropdown-menu" aria-labelledby="customer_menu">
							<!--a class="dropdown-item" href="#">Личные данные</a>
							<a class="dropdown-item" href="#">Настройки</a-->
							{foreach $session->menu.group as $mm}
								{if $mm.id == '.top_menu'}
									{foreach $mm.group as $m}
										<a class="dropdown-item" action_id="{$m.id}">{$m.name}</a>
									{/foreach}
								{/if}
							{/foreach}
						</div>
						{/if}		
					</div>
				</div>
				{block name=breadcrumb}
					{$smarty.block.child}
					{if $breadcrumb}
						<ol class="breadcrumb">
						{foreach $breadcrumb as $b}
							{if !isset($b.id)}
								<li class="active">{$b.name}</li>
							{else}
								<li><a onclick="" action_id="{$b.id}">{if $b.id == '.'}Главная{else}{$b.name}{/if}</a></li>
							{/if}
						{/foreach}
						</ol>
					{/if}
				{/block}

				{block name=page}{/block}

				<div class="customer-portal-footer">
					<a>&copy; 2025 Надежные Сетевые Решения</a>
				</div>

			</div>
		{/if}


		<script src="/templates/common/lib/jquery/jquery.min.js"></script>
		<script src="/templates/common/lib/bootstrap/js/tether.min.js"></script>
		<script src="/templates/common/lib/bootstrap/js/bootstrap.js"></script>
		<script src="/templates/common/main.js"></script>

		{block name=script}{/block}
	</body>

</html>

