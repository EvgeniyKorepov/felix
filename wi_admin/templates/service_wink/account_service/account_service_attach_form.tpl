{extends file='bl_billing/account/account_service_attach_form.tpl'}

{block name=service_options}
{if $account_params[0]}{$phone=$account_params[0].phone}{/if}
<div class="row" name="service_params_ctl" ctl="service_wink_attach_form">
	<div class="col-md-12">
		<div class="form-group">
			<label class="col-md-4 control-label">Номер телефона</label>
			<div class="col-md-8">
				<input name="options[phone]" class="form-control" type="text" format="{$phone_format[1].format}" value="{$phone}" />
			</div>
		</div>
	</div>
</div>

{/block}
