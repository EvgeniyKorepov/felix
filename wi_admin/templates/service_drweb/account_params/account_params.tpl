<div class="row" name="account_params" ctl="service_drweb_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_drweb_account_params">
		<input name="service_drweb_account_id" type="hidden" value="{$account_id}" />
		<input name="service_drweb_id" type="hidden" value="{$ap.id}" />
		<input name="service_drweb_f_auto" value="{$ap.f_auto}" type="hidden" />

		<div class="col-sm-12">
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">ID станции</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_drweb_station_id" type="text" class="form-control" value="{$ap.station_id}" placeholder=""
					{if $ap.auto}disabled{/if}
					>
				</div>
				<div class="hidden-md hidden-lg col-sm-12 form-group"></div>
				<label class="col-md-1 col-sm-4 control-label">Пароль</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_drweb_password" type="text" class="form-control" value="{$ap.password}" 
					{if $ap.auto}disabled{/if}
					>
				</div>
			</div>	
		</div>
	</form>
</div>