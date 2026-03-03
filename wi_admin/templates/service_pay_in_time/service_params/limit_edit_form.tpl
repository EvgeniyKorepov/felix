{include file="service_inet/service_params/i18n.tpl"}

<div class="window" ctl="service_pay_in_time_limit_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $rate_limit.id}
				Редактирование модификатора ограничения скорости
				{else}
				Новый модификатор ограничения скорости
				{/if}
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal">
					<div class="row form-inner">
						<div class="col-md-12 col-sm-12">

							<form name="fm_service_pay_in_time_limit">
								<input name="rate_limit[service_id]" type="hidden" value="{$rate_limit.service_id}" />
								<input name="rate_limit[id]" type="hidden" value="{$rate_limit.id}" />

								<div class="form-group">
									<label class="col-xs-5 control-label">Шаг увеличения скорости</label>
									<div class="col-xs-4">
										<input name="rate_limit[value_delta]" type="hidden" value="{$rate_limit.value_delta}" >
										<input name="rate_value_delta" type="text" class="form-control" value="{call name=print_transfer_rate rate=$rate_limit.value_delta no_suffix=1}" validate="non-empty,integer,non-negative" >
									</div>
									<div class="col-xs-3">
										{call name=print_rate_multiplier rate=$rate_limit.value_delta assign=rate_multiplier}
										<select name="rate_value_delta_multiplier" class="form-control">
											<option {if $rate_multiplier == "1000000000"}selected{/if} value="1000000000">Гбит/с</option>
											<option {if $rate_multiplier == "1000000" || $rate_multiplier == "0"}selected{/if} value="1000000">Мбит/с</option>
											<option {if $rate_multiplier == "1000"}selected{/if} value="1000">Кбит/с</option>
											<option {if $rate_multiplier == "1"}selected{/if} value="1">бит/с</option>
										</select>
									</div>
								</div>
					
								<div class="form-group">
									<label class="col-xs-5 control-label">Максимальное значение скорости</label>
									<div class="col-xs-4">
										<input name="rate_limit[value_max]" type="hidden" value="{$rate_limit.value_max}" >
										<input name="rate_value_max" type="text" class="form-control" value="{call name=print_transfer_rate rate=$rate_limit.value_max no_suffix=1}" validate="non-empty,integer,non-negative" >
									</div>
									<div class="col-xs-3">
										{call name=print_rate_multiplier rate=$rate_limit.value_max assign=rate_multiplier}
										<select name="rate_value_max_multiplier" class="form-control">
											<option {if $rate_multiplier == "1000000000"}selected{/if} value="1000000000">Гбит/с</option>
											<option {if $rate_multiplier == "1000000" || $rate_multiplier == "0"}selected{/if} value="1000000">Мбит/с</option>
											<option {if $rate_multiplier == "1000"}selected{/if} value="1000">Кбит/с</option>
											<option {if $rate_multiplier == "1"}selected{/if} value="1">бит/с</option>
										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-xs-5 control-label">Класс трафика</label>
									<div class="col-xs-4">
										{foreach $service_inet_traffic_class as $id => $tc}
											{$checked= in_array($id, $rate_limit.traffic_class_id)}
											{if $tc.active || $checked}
											<div>
												<label><input type="checkbox" name="rate_limit[traffic_class_id][]"
												value="{$id}"{if $checked} checked{/if}
												> {$tc.name}</label>
											</div>
											{/if}
										{/foreach}
									</div>
								</div>

					
								<div class="form-group">
									<label class="col-xs-5 control-label">Максимальная задержка платежа</label>
									<div class="col-xs-4">
										<input name="rate_limit[max_payment_delay]" type="hidden" value="{$rate_limit.max_payment_delay}">
										<input name="max_payment_delay" type="text" class="form-control" value="{call name=print_time time=$rate_limit.max_payment_delay no_suffix=1}" validate="non-empty,integer,non-negative">
									</div>
									<div class="col-xs-3">
										{call name=print_time_multiplier time=$rate_limit.max_payment_delay assign=time_multiplier}
										<select name="max_payment_delay_multiplier" class="form-control">
											<option {if $time_multiplier == "86400"}selected{/if} value="86400">д</option>
											<option {if $time_multiplier == "3600" || $time_multiplier == "0"}selected{/if} value="3600">ч</option>
											<option {if $time_multiplier == "60"}selected{/if} value="60">мин</option>
											<option {if $time_multiplier == "1"}selected{/if} value="1">сек</option>
										</select>
									</div>
								</div>
					
					

								<div class="form-group" style="margin-top:50px">
									<label class="col-xs-5 control-label">Приоритет</label>
									<div class="col-xs-2">
										<input name="rate_limit[priority]" type="text" class="form-control"
										value="{$rate_limit.priority}" validate="non-empty,integer,non-negative">
									</div>
								</div>


							</form>									
						</div>

					</div><!-- /form-inner -->
								
				</div><!-- /form-horizontal -->		
			</div><!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" 
							confirm="Вы действительно хотите удалить модификатор ограничения скорости ?" 
							class="btn btn-link btn-delete" value="Удалить" />
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div><!-- /modal-footer -->
		</div><!-- /modal-content -->
	</div><!-- /modal-dialog -->
</div><!-- /modal -->

