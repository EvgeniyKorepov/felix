{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}

<form name="fm_pm_paymaster" action="" method="post">
	<input type="hidden" name="action_id" value="{$payment_service.id}" >
	<input type="hidden" name="personal_account_num" value="" >
	<input type="hidden" name="method" value="" >


	<div class="row" >
		<div class="cell col-lg-12" >
			<div class="form form-payment-params">
				<h1>{$payment_service.name}</h1>
					<div class="form-group form-group-lg row">					
						<label class="col-md-3 col-sm-4 form-control-label">Сумма платежа</label>
						<div class="col-md-3 col-sm-5">
							<div class="input-group">
								<input name="sum" type="number" step="0.01" class="form-control" value="{$sum}" placeholder="">
								<span class="input-group-addon" style="border:none; background-color:transparent;"> {$currency[$session->personal_account.currency].sign}</span>
							</div>
						</div>
					</div>
					{if $send_fiscal_data}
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


{/block}

{block name=script}
		<script src="/templates/pm_paymaster/pm_paymaster.js"></script>
{/block}
