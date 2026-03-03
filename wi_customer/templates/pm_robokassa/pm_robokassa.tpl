{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}

<form name="fm_pm_robokassa" action="" method="post">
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
					<div class="form-group form-group-lg row" style="margin-top:60px;">
						<div class="col-sm-3 col-md-offset-3 col-sm-offset-4">
							<button name="btn_submit" type="button" class="btn btn-wide">Далее</button>
						</div>
					</div>
			</div>
		</div>
	</div>

</form>

<form name="fm_pm_robokassa_" action="{$form.url}" method="post" >

	<input type="hidden" name="MrchLogin" value="{$form.merchant_login}">
	<input type="hidden" name="InvId" value="{$form.inv_id}">
	{if $form.receipt != ''}<input type="hidden" name="Receipt" value="{$form.receipt}">{/if}
	<input type="hidden" name="Desc" value="{$form.description}">
	<input type="hidden" name="SignatureValue" value="{$form.crc}">
	<input type="hidden" name="IncCurrLabel" value="{$form.inc_curr_label}">
	<input type="hidden" name="OutSum" value="{$form.out_sum}">
	{if $form.inc_sum}<input type="hidden" name="shp_IncSum" value="{$form.inc_sum}">{/if}
	<input type="hidden" name="shp_PersonalAccountId" value="{$form.personal_account_id}">

	<input type="hidden" name="form_ready" value="{$form.form_ready}">

</form>

{/block}

{block name=script}
		<script src="/templates/pm_robokassa/pm_robokassa.js"></script>
{/block}
