{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}

<form name="fm_pm_yoomoney" action="" method="post">
	<input type="hidden" name="action_id" value="{$payment_service.id}" >
	<input type="hidden" name="personal_account_num" value="" >
	<input type="hidden" name="method" value="" >

	<div class="row" >
		<div class="cell col-lg-12" >
			<div class="form form-payment-params">
				<h1>{$payment_service.name}</h1>
					<div class="form-group form-group-lg row">
						<label class="col-md-3 col-sm-4 form-control-label">Сумма платежа</label>
						<div class="col-md-3 col-sm-4">
							<div class="input-group">
								<input name="sum" type="number" step="0.01" class="form-control" value="{$sum}" placeholder="" >
								<span class="input-group-addon" style="border:none; background-color:transparent;"> {$currency[$session->personal_account.currency].sign}</span>
							</div>
						</div>
					</div>
					{if $form.fee_method != 'operator' && $form.fee_percent > 0}
					<div class="form-group form-group-lg row">
						<label class="col-md-3 col-sm-4 form-control-label">Комиссия ЮMoney</label>
						<div class="col-md-5 col-sm-6">
							<span style="font-size:1.6rem;line-height: 2.8rem">{$form.fee_percent} %</span>
						</div>
					</div>
					{/if}
					<div class="form-group form-group-lg row" style="margin-top:60px;">
						<div class="col-sm-3 col-md-offset-3 col-sm-offset-4">
							<button name="btn_submit" type="button" class="btn btn-wide">Далее</button>
						</div>
					</div>
			</div>
		</div>
	</div>

</form>

<form name="fm_pm_yoomoney_" action="{$form.url}" method="post" >

	<input type="hidden" name="receiver" value="{$form.receiver}">
	<input type="hidden" name="quickpay-form" value="shop">
	<input type="hidden" name="targets" value="{if $form.targets == ''}Оплата услуг связи{else}{$form.targets}{/if}">
	<input type="hidden" name="paymentType" value="AC">
	<input type="hidden" name="sum" value="{$form.sum}">
	<input type="hidden" name="label" value="{$form.label}">

	<input type="hidden" name="form_ready" value="{$form.form_ready}">

</form>

{/block}

{block name=script}
		<script src="/templates/pm_yoomoney/pm_yoomoney.js"></script>
{/block}
