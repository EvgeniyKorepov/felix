{extends file='bl_billing/account/account_service_attach_form.tpl'}

{block name=service_options}

<div class="row" name="service_params_ctl" ctl="service_real_ip_attach_form">
	<div class="col-md-12">
		<div class="form-group">
			<label class="col-md-4 control-label">Локальный адрес</label>
			<div class="col-md-8">
				<select name="options[account_params_id]" class="form-control">
					{foreach $account_params as $ap}
						{if $ap.params['real_ip']}{continue}{/if}
						{$ok=1}
						{foreach $usage as $u}
							{if $u.account_params_id == $ap.id}
								{$ok=0}
								{break}
							{/if}
						{/foreach}
						{if $ok}
							<option value="{$ap.id}">{$ap.string}</option>
						{/if}
					{/foreach}
				</select>
			</div>
		</div>
	</div>
</div>

{/block}
