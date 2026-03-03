<div class="row" name="account_params" ctl="service_ufanet_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_ufanet_account_params">
		<input name="service_ufanet[account_id]" type="hidden" value="{$account_id}" />
		<input name="service_ufanet[id]" type="hidden" value="{$ap.id}" />

		<div class="col-xs-12">
			
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID пользователя</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_ufanet[ufanet_user_id]" type="text" class="form-control" value="{$ap.ufanet_user_id}" disabled>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Логин</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_ufanet[login]" type="text" class="form-control" value="{$ap.provider_prefix}{$ap.login}" disabled>
				</div>
			</div>	
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Пароль</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_ufanet[password]" type="text" class="form-control" value="{$ap.password}" 
					validate="non-empty"
					>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Номер телефона</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_ufanet[phone]" type="text" class="form-control" value="{$ap.phone}" 
					format="{$phone_format[1].format}"
					>
				</div>
			</div>

		</div>
	</form>
</div>