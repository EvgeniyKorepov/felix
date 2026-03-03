<div class="row" name="account_params" ctl="service_moovi_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_moovi_account_params">
		<input name="service_moovi[account_id]" type="hidden" value="{$account_id}" />
		<input name="service_moovi[id]" type="hidden" value="{$ap.id}" />
		<input name="placeholder" type="hidden" value="создать автоматически" />


		<div class="col-xs-12">
			
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID пользователя</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_moovi[moovi_user_id]" type="text" class="form-control" value="{$ap.moovi_user_id}" disabled>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID смарт-аккаунта</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_moovi[moovi_account_id]" type="text" class="form-control" value="{$ap.moovi_account_id}" disabled>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Логин</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_moovi[login]" type="text" class="form-control" value="{$ap.login}" validate="non-empty"
					{if !$ap.id}disabled{/if}>
				</div>
			</div>	
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Пароль</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_moovi[password]" type="text" class="form-control" value="{$ap.password}" 
					validate="non-empty"
					{if !$ap.id}disabled{/if}>
				</div>
			</div>
			{if !$ap.id}
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label"></label>
				<div class="col-lg-8 col-md-8 col-sm-8">
					<div class="checkbox">
						<label>
							<input name="service_moovi[create_user]" type="checkbox" value="1">Создать нового пользователя на сервере MOOVI
						</label>
					</div>
				</div>
			</div>
			{/if}
		</div>
	</form>
</div>