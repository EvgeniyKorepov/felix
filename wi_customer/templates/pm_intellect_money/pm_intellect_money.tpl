{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}

<form name="fm_pm_intellect_money" action="" method="post">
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
								<input name="sum" type="number" step="0.01" class="form-control" value="{$sum}" placeholder="">
								<span class="input-group-addon" style="border:none; background-color:transparent;"> {$currency[$session->personal_account.currency].sign}</span>
							</div>
						</div>
					</div>
					<div class="form-group form-group-lg row">					
						<label class="col-md-3 col-sm-4 form-control-label">Email абонента</label>
						<div class="col-md-3 col-sm-5">
							<div class="input-group">
								<input name="email" type="email" class="form-control" value="{$email}"
									   format="{$customer_contact_type[21].format}"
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

<form name="fm_pm_intellect_money_" action="{$form.url}" method="get" >

	<input type="hidden" name="eshopId" value="{$form.eshop_id}">
	<input type="hidden" name="orderId" value="{$form.order_id}">
	<input type="hidden" name="user_email" value="{$form.user_email}">
	<!--input type="hidden" name="serviceName" value="{$form.service_name}"-->
	<input type="hidden" name="recipientAmount" value="{$form.recipient_amount}">
	<input type="hidden" name="recipientCurrency" value="{if $form.test_mode == 1}TST{else}{$form.recipient_currency}{/if}">
	<input type="hidden" name="successUrl" value="{$form.return_url}">
	<input type="hidden" name="failUrl" value="{$form.return_url}">
	<input type="hidden" name="backUrl" value="{$form.return_url}">
	<input type="hidden" name="UserField_1" value="{$form.personal_account_id}">

	<input type="hidden" name="merchantReceipt" value='{$form.merchant_receipt}'>

	<input type="hidden" name="form_ready" value="{$form.form_ready}" disabled>

</form>

{/block}

{block name=script}
		<script src="/templates/pm_intellect_money/pm_intellect_money.js"></script>
{/block}
