<div class="row" name="account_params" ctl="service_forpost_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_forpost_account_params">
		<input name="service_forpost[account_id]" type="hidden" value="{$account_id}" />
		<input name="service_forpost[id]" type="hidden" value="{$ap.id}" />

		<div class="col-xs-12">
			
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID аккаунта</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_forpost[forpost_account_id]" type="text" class="form-control" value="{$ap.forpost_account_id}" disabled>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID пользователя</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_forpost[forpost_user_id]" type="text" class="form-control" value="{$ap.forpost_user_id}" disabled>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Логин</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_forpost[login]" type="text" class="form-control" value="{$ap.login}" validate="non-empty"
					{if !$ap.id}disabled{/if}>
				</div>
			</div>	
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Пароль</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_forpost[password]" type="text" class="form-control" value="{$ap.password}" 
					validate="non-empty"
					{if !$ap.id}disabled{/if}>
				</div>
			</div>
		</div>
	</form>
</div>