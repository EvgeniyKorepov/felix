{extends file='bl_billing/account/account_service_attach_form.tpl'}

{block name=service_options}

<div class="row" name="service_params_ctl" ctl="service_promised_payment_attach_form">
	<div class="col-md-12">
		<input name="options[remove_financial_block]" value="1" type="hidden">
		<input name="options[ignore_money_shortage]" value="1" type="hidden">
		<input name="options[promised_payment_sum]" value="0" type="hidden">
		
		{if $promised_payment.max_sum >= 0}
		<div class="form-group">
			<label class="col-sm-4 control-label">Сумма платежа</label>
			<div class="col-sm-5">
				<div class="input-group">
					<input name="options[promised_payment_sum]" class="form-control" value="{$promised_payment.max_sum|round:2}" readonly="1" >
					<span class="input-group-addon" style="border:none; background-color:transparent;width:60px;text-align: left;"> {$currency[$account.personal_account.currency].sign}</span>
				</div>
			</div>
		</div>
		{/if}
		
		<div class="form-group">
			<label class="col-sm-4 control-label">Срок погашения</label>
			<div class="col-sm-5">
				<div class="input-group">
					<input name="options[promised_payment_days]" class="form-control" value="" readonly="1" placeholder="автоматически" 
					validate="positive,integer"
					><span class="input-group-addon" style="border:none; background-color:transparent;width:60px;text-align: left;"> дней</span>
				</div>
			</div>
		</div>
		<div class="form-group">
			<label class="col-sm-4 control-label"></label>
			<div class="col-sm-5">
				<div class="checkbox">
					<label>
						<input name="options[skip_checks]" type="checkbox" value="1">Игнорировать ограничения
					</label>
				</div>
			</div>
		</div>
	</div>
</div>

{/block}

{block name=common_options}{/block}