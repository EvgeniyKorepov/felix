<div class="row" name="account_params" ctl="service_tvip_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_tvip_account_params">
		<input name="service_tvip[account_id]" type="hidden" value="{$account_id}" />
		<input name="service_tvip[id]" type="hidden" value="{$ap.id}" />

		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID аккаунта</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_tvip[tvip_account_id]" type="text" class="form-control" value="{$ap.tvip_account_id}" disabled>
				</div>
			</div>
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Логин</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_tvip[login]" type="text" class="form-control" value="{$ap.login}" validate="non-empty"
					{if !$ap.id}disabled{/if}>
				</div>
			</div>	
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Пароль</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_tvip[password]" type="text" class="form-control" value="{$ap.password}" 
					validate="non-empty"
					{if !$ap.id}disabled{/if}>
				</div>
			</div>
		</div>
	</form>
</div>