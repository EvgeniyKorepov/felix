{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{$payment_service=$session->get_menu()}

<form name="fm_pm_qiwi_wallet" action="" method="post">
	<input type="hidden" name="action_id" value="{$payment_service.id}" >
	<input type="hidden" name="personal_account_num" value="" >
	<input type="hidden" name="method" value="" >


	<div class="row" >
		<div class="cell col-lg-12" >
			<div class="form form-payment-params">
				<h1>{$payment_service.name}</h1>
					<div class="form-group form-group-lg row">					
						<label class="col-md-3 col-sm-4 form-control-label">Номер телефона</label>
						<div class="col-md-5 col-sm-7">
							<div class="input-group">
								<span name="phone_number_prefix" class="input-group-addon" style="font-size:1.2em">+7</span>
								<input name="phone_number_" type="tel" class="form-control" placeholder="9123456789" 
									value="{$phone_number_}" 
								>
								<input name="phone_number" type="hidden" value="" >
							</div>
						</div>
					</div>
					<div class="form-group form-group-lg row">					
						<label class="col-md-3 col-sm-4 form-control-label">Сумма платежа</label>
						<div class="col-md-3 col-sm-5">
							<div class="input-group">
								<input name="sum" type="number" step="0.01" class="form-control" value="{$sum}" placeholder="" >
								<span class="input-group-addon" style="border:none; background-color:transparent;"> {$currency[$session->personal_account.currency].sign}</span>
							</div>
						</div>
					</div>
					<div>
						{if $payment_method_id == '.personal_account.new_payment.cash'}
						После нажатия кнопки &laquo;Далее&raquo; будет сформитрован счёт на оплату услуг.<br>
						В ближайшем QIWI Терминале вы можете оплатить данный счет наличными, нажав на терминале кнопку &laquo;Visa QIWI Wallet&raquo;.
						{/if}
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


{/block}

{block name=script}
		<script src="/templates/pm_qiwi_wallet/pm_qiwi_wallet.js"></script>
{/block}
