{extends file='bl_customer_portal/payment.tpl'}

{block name=form}

{assign var=payment_service value=$session->get_menu()}

<form name="fm_pm_scratch_card" action="" method="post">
	<input type="hidden" name="action_id" value="{$payment_service.id}" >
	<input type="hidden" name="personal_account_num" value="" >
	<input type="hidden" name="method" value="" >


	<div class="row" >
		<div class="cell col-lg-12" >
			<div class="form form-payment-params">
				<div class="form-group form-group-lg row">					
					<label class="col-md-3 col-sm-4 form-control-label">Номер карты</label>
					<div class="col-md-3 col-sm-5">
						<div class="input-group">
							<input name="card_number" type="number" class="form-control" placeholder="" 
								value="{$card_number}" >
						</div>
					</div>
				</div>
				<div class="form-group form-group-lg row">					
					<label class="col-md-3 col-sm-4 form-control-label">PIN-код</label>
					<div class="col-md-3 col-sm-5">
						<div class="input-group">
							<input name="card_pin" class="form-control" placeholder="" 
								value="{$card_pin}" >
						</div>
					</div>
				</div>
				<div class="form-group form-group-lg row" style="margin-top:60px;">
					<div class="col-sm-3 col-md-offset-3 col-sm-offset-4">
						<button name="btn_submit" type="button" class="btn btn-wide">Пополнить</button>
					</div>
				</div>
			</div>
		</div>
	</div>

</form>


{/block}

{block name=script}
		<script src="/templates/pm_scratch_card/pm_scratch_card.js"></script>
{/block}
