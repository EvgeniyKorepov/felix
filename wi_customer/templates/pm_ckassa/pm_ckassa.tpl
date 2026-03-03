{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}

<form name="fm_pm_ckassa" action="" method="post">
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

<form name="fm_pm_ckassa_" action="{$form.url}" method="get">

	<input type="hidden" name="Л_СЧЕТ" value="{$form.acc}">
	<input type="hidden" name="ФИО" value="{$form.customer_name}">
	<input type="hidden" name="amount" value="{$form.amount}">
	<input type="hidden" name="service" value="{$form.service_code}">

	<input type="hidden" name="form_ready" value="{$form.form_ready}">

</form>

{/block}

{block name=script}
		<script src="/templates/pm_ckassa/pm_ckassa.js"></script>
{/block}
