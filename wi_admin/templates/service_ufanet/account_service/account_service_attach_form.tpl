{extends file='bl_billing/account/account_service_attach_form.tpl'}

{block name=service_options}
{if !$account_params[0]}
<div class="row" name="service_params_ctl" ctl="service_ufanet_attach_form">
	<div class="col-md-12">
		<div class="form-group">
			<label class="col-md-4 control-label">Номер телефона</label>
			<div class="col-md-8">
				<input name="options[phone]" class="form-control" type="text" format="{$phone_format[1].format}" />
			</div>
		</div>
		<div class="form-group">
			<label class="col-md-2 control-label">Адрес дома</label>
			<div class="col-md-10"><label class="control-label" style="text-align:left">
				{if $address_match}
				<input name="options[ufanet_building_id]" type="hidden" value="{$address_match[0].ufanet_building_id}" >
				<i class="fa fa-circle account-block-0"></i>{$address_match[0].ufanet_string_view}
				{else}
				<input name="options[ufanet_building_id]" type="hidden" value="0" >
				<i class="fa fa-circle account-block-1"></i>Соответствие не найдено
				{/if}</label>
			</div>
		</div>
		{if $service_params.address_match_required}
		{if !$address_match}
		<div class="form-group">
			<label class="col-md-4 control-label"></label>
			<div class="col-md-8" style="padding-right:0">
				<div class="checkbox">
					<label><input name="options[attach_without_address]" type="checkbox" value="1"
						>Подключить без привязки адреса дома</label>
				</div>
			</div>
		</div>			
		{/if}
		{/if}
	</div>
</div>
{/if}
{/block}
