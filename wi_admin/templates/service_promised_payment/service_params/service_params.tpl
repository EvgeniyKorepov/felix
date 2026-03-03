{$service_params= $service_promised_payment_params}
<div name="service_promised_payment_service_params" ctl="service_promised_payment_service_params">

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Параметры услуги</div>
		</div>
	</div>

	<div class="row">
		<div class="col-lg-6 col-md-8 col-sm-12">
	
			<div class="form-group">
				<label class="col-xs-4 control-label">Алгоритм работы услуги</label>
				<div class="col-xs-8">
	
					<select name="service[service_params][algo_max_sum]" type="text" class="form-control">
						{foreach $algo_max_sum as $id => $a}
						<option value="{$id}" {if $service_params.algo_max_sum == $id}selected{/if}>{$a}</option>
						{/foreach}
					</select>
	
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-4 control-label">Действия при неоплате</label>
				<div class="col-xs-8">
					<select name="service[service_params][algo_nonpayment]" type="text" class="form-control">
						{foreach $algo_nonpayment as $id => $a}
						<option value="{$id}" {if $service_params.algo_nonpayment == $id}selected{/if}>{$a}</option>
						{/foreach}
					</select>
				</div>
			</div>
		
		
			<div class="form-group" name="service_max_sum_">
				<label class="col-xs-9 control-label">Максимальная сумма обещанного платежа</label>
				<div class="col-xs-3">
					<input class="form-control" type="text" name="service[service_params][max_sum]" 
						value="{$service_params.max_sum}" validate="number,positive,non-empty"
					/>
				</div>
			</div>

			
			<div class="form-group" name="service_manual_sum_">
				<label class="col-xs-2 control-label"></label>
				<div class="col-xs-10">
					<div class="checkbox">
						<label><input name="service[service_params][manual_sum]" type="checkbox" value="1"
						{if $service_params.manual_sum == 1}checked{/if}
						>Разрешить изменение пользователем суммы обещанного платежа</label>
					</div>
				</div>
			</div>

			<div class="form-group">
				<label class="col-xs-2 control-label"></label>
				<div class="col-xs-10">
					<div class="checkbox">
						<label><input name="service[service_params][early_detach]" type="checkbox" value="1"
						{if $service_params.early_detach == 1}checked{/if}
						>Досрочно отключать услугу после оплаты обещанного платежа</label>
					</div>
				</div>
			</div>


	
		</div>

		<div class="col-lg-6 col-md-8 col-sm-12">
	
			<div class="form-group">
				<label class="col-xs-9 control-label">До окончания расчетного периода не более (дней)</label>
				<div class="col-xs-3">
					<input class="form-control" type="text" name="service[service_params][time_to_close]" 
						value="{$service_params.time_to_close}" validate="integer,non-negative" placeholder="0"
					/>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-9 control-label">После финансовой блокировки не более (дней)</label>
				<div class="col-xs-3">
					<input class="form-control" type="text" name="service[service_params][time_after_block]" 
						value="{$service_params.time_after_block}" validate="integer,non-negative" placeholder="0"
					/>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-9 control-label">Баланс лицевого счета не менее</label>
				<div class="col-xs-3">
					<input class="form-control" type="text" name="service[service_params][minimal_balance]" 
						value="{$service_params.minimal_balance}" validate="number" placeholder="0"
					/>
				</div>
			</div>
			<div class="form-group">
				<label class="col-xs-9 control-label">После блокировки из-за несвоевременной оплаты не менее (дней)</label>
				<div class="col-xs-3">
					<input class="form-control" type="text" name="service[service_params][timely_payment]" 
						value="{$service_params.timely_payment}" validate="number" placeholder="0"
					/>
				</div>
			</div>
	
		</div>


	</div>
</div>