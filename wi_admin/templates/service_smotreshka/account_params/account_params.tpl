<div class="row" name="account_params" ctl="service_smotreshka_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_smotreshka_account_params">
		<input name="service_smotreshka[account_id]" type="hidden" value="{$account_id}" />
		<input name="service_smotreshka[id]" type="hidden" value="{$ap.id}" />

		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Логин</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_smotreshka[username]" type="text" class="form-control" value="{$ap.username}" placeholder=""
					disabled
					>
				</div>
			</div>	
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Пароль</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_smotreshka[password]" type="text" class="form-control" value="{$ap.password}" >
				</div>
			</div>	
		</div>
	</form>
</div>