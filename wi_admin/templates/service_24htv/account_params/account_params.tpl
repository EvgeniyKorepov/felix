<div class="row" name="account_params" ctl="service_24htv_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_24htv_account_params">
		<input name="service_24htv[account_id]" type="hidden" value="{$account_id}" />

		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID пользователя</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_24htv[user_id]" type="text" class="form-control" value="{$ap.user_id}" disabled>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Телефон</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_24htv[phone]" type="text" class="form-control" value="{$ap.phone}" disabled>
				</div>
			</div>	
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Логин</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_24htv[username]" type="text" class="form-control" value="{$ap.username}" disabled>
				</div>
			</div>	
		</div>
	</form>
</div>