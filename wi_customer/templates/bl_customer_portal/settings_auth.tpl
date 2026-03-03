{extends file="`$main_tpl`"}

{block name=breadcrumb}
	{assign var=breadcrumb value=$session->get_breadcrumb()}
{/block}



{block name=page}

{$menu=$session->get_menu()}

<form name="fm_settings_auth" action="" method="post">
	<input type="hidden" name="action_id" value="{$menu.id}" >
	<input type="hidden" name="method" value="" >

	<div class="row">
		<div class="cell col-lg-12">
			<div class="page-header">
				<h1>{$menu.name}</h1>
			</div>
			
			{if $method == 'change'}
				{if $errno == 0}
					<div class="success_message">
						<h2>Операция успешно завершена</h2>
						<p>Пароль на доступ в Личный кабинет успешно изменен.</p>
					</div>
				{else}
					<div class="error_message">
						<h2>Произошла ошибка при выполнении операции</h2>
						<p>{if $errno == 1}Неверный пароль.
						{else if $errno == 2}Новый и старый пароли не должны совпадать.
						{else if $errno == 3}Введённый пароль слишком простой. Пожалуйста, введите более сложный пароль и попробуйте снова.
						{else if $errno == 4}Введённый пароль превышает максимальную разрешенную длину.
						{else if $errno == 5}Введённый пароль слишком простой. Пожалуйста, введите более сложный пароль и попробуйте снова.
						{else if $errno == 6}Введённый пароль слишком простой. Пожалуйста, введите более сложный пароль и попробуйте снова.
						{else if $errno == 7}Введённый пароль содержит недопустимые символы.
						{/if}<br>
						Пароль на доступ в Личный кабинет НЕ изменен.</p>
					</div>
				{/if}
			{/if}
			
			<div class="form">
				<div class="form-group form-group-lg row">
					<div class="col-sm-12">
						<h1>Сменить пароль</h1>
						<br>
						<p>Пароль должен содержать не менее 6 и не более 26 символов, включая хотя бы одну цифру и хотя бы одну латинскую букву. Кириллические буквы не поддерживаются.</p>
					</div>
				</div>

				<div class="form-group form-group-lg row">					
					<label class="col-md-2 col-sm-4 form-control-label">Старый пароль</label>
					<div class="col-md-3 col-sm-5">
						<div class="input-group">
							<input name="old_password" type="password" class="form-control" placeholder="Старый пароль" 
								value="{if $method == 'change' && $errno != 0}{$old_password}{/if}" autocomplete="off" >
						</div>
					</div>
				</div>
				<div class="form-group form-group-lg row">					
					<label class="col-md-2 col-sm-4 form-control-label">Новый пароль</label>
					<div class="col-md-3 col-sm-5">
						<div class="input-group">
							<input name="new_password" type="password" class="form-control" placeholder="Новый пароль" 
								value="" autocomplete="off">
						</div>
					</div>
				</div>
				<div class="form-group form-group-lg row" style="margin-top:60px;">
					<div class="col-sm-3 col-md-offset-2 col-sm-offset-4">
						<button name="btn_submit" type="button" class="btn">Сменить пароль</button>
					</div>
				</div>


			</div>
		</div>
	</div>



</form>

{/block}



{block name=script}
		<script src="/templates/bl_customer_portal/settings_auth.js"></script>
{/block}

