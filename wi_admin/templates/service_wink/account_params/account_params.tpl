<div class="row" name="account_params" ctl="service_wink_account_params">

	{assign var=ap value=$account_params}
	<form name="fm_service_wink_account_params">
		<input name="service_wink[account_id]" type="hidden" value="{$account_id}" />
		<input name="service_wink[id]" type="hidden" value="{$ap.id}" />

		<div class="col-xs-12">
			<div class="form-group">
				<label class="col-lg-3 col-md-3 col-sm-4 control-label">Номер телефона</label>
				<div class="col-lg-4 col-md-4 col-sm-8">
					<input name="service_wink[phone]" type="text" class="form-control" value="{$ap.phone}" placeholder=""
					disabled
					>
				</div>
			</div>	
		</div>
	</form>
</div>