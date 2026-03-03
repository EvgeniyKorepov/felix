{extends file='bl_billing/account/account_service_attach_form.tpl'}

{block name=service_options}
<div class="row" name="service_params_ctl" ctl="service_softline_attach_form" style="padding-bottom:30px">
	<div class="col-md-12">
		{if $service_params.input_required == 0}
		{else if $service_params.input_required == 1}
		<div class="form-group">
			<label class="col-md-5 control-label">Email</label>
			<div class="col-md-7">
				<input name="options[email]" class="form-control" type="text" value="" validate="email" />
			</div>
		</div>
		{else if $service_params.input_required == 2}
		<div class="form-group">
			<label class="col-md-5 control-label">Номер телефона</label>
			<div class="col-md-7">
				<input name="options[phone]" class="form-control" type="text" format="{$phone_format[1].format}" />
			</div>
		</div>
		{else if $service_params.input_required == 3 || $service_params.input_required == 4}
		<div class="form-group">
			<label class="col-md-5 control-label">Выберите способ регистрации</label>
			<div class="col-md-7">
				<div class="radio">
  					<label><input type="radio" name="reg_type" value="phone" {if $service_params.input_required == 3}checked{/if}>Номер телефона</label>
				</div>
				<div class="radio">
  					<label><input type="radio" name="reg_type" value="email" {if $service_params.input_required == 4}checked{/if}>Email</label>
				</div>
			</div>
		</div>
		{$disabled= 0}
		{if $service_params.input_required != 4}{$disabled= 1}{/if}
		<div name="input_email" class="form-group" {if $disabled}style="display:none"{/if}>
			<label class="col-md-5 control-label">Email</label>
			<div class="col-md-7">
				<input name="options[email]" class="form-control" type="text" value="" validate="email" {if $disabled}disabled{/if} />
			</div>
		</div>
		{$disabled= 0}
		{if $service_params.input_required != 3}{$disabled= 1}{/if}
		<div name="input_phone" class="form-group" {if $disabled}style="display:none"{/if}>
			<label class="col-md-5 control-label">Номер телефона</label>
			<div class="col-md-7">
				<input name="options[phone]" class="form-control" type="text" format="{$phone_format[1].format}" {if $disabled}disabled{/if} />
			</div>
		</div>

		{/if}
	</div>
</div>


{/block}
