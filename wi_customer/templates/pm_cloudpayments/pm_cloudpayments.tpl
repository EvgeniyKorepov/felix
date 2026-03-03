{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}
<script src="https://widget.cloudpayments.ru/bundles/cloudpayments"></script>


<form name="fm_pm_cloudpayments" action="" method="post">
	<input type="hidden" name="action_id" value="{$payment_service.id}" >
	<input type="hidden" name="personal_account_num" value="" >
	<input type="hidden" name="method" value="" >
	<input type="hidden" name="status" value="" >

	<div class="row" >
		<div class="cell col-lg-12" >
			<div class="form form-payment-params">
				<h1>{$payment_service.name}</h1>
					<div class="form-group form-group-lg row">					
						<label class="col-md-3 col-sm-4 form-control-label">Сумма платежа</label>
						<div class="col-md-3 col-sm-4">
							<div class="input-group">
								<input name="sum" type="number" step="0.01" class="form-control" value="{$sum}" placeholder="">
								<span class="input-group-addon" style="border:none; background-color:transparent;"> {$currency[$session->personal_account.currency].sign}</span>
							</div>
						</div>
					</div>
					<div class="form-group form-group-lg row">					
						<label class="col-md-3 col-sm-4 form-control-label">Телефон абонента</label>
						<div class="col-md-3 col-sm-5">
							<div class="input-group">
								<input name="phone" type="text" class="form-control" value="{$phone}"
									   format="{$customer_contact_type[11].format}"
									   >
								<span class="input-group-addon" style="border:none; background-color:transparent;visibility:hidden">{$currency[$session->personal_account.currency].sign}</span>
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

<form name="fm_pm_cloudpayments_" >

    <input type="hidden" name="publicId" value="{$form.public_id}" >
    <input type="hidden" name="description" value="{$form.description}" >
    <input type="hidden" name="amount" value="{$form.sum}" >
	<input type="hidden" name="currency" value="{$form.currency_code_a3}">
	<input type="hidden" name="accountId" value="{$form.personal_account_id}">
	<input type="hidden" name="phone" value="{$form.phone}">

	<input type="hidden" name="form_ready" value="{$form.form_ready}">

</form>


{/block}

{block name=script}
		<script src="/templates/common/lib/jquery.maskedinput/jquery.maskedinput.js"></script>
		<script src="/templates/pm_cloudpayments/pm_cloudpayments.js"></script>
		
{/block}
