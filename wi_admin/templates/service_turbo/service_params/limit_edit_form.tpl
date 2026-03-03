{include file="service_inet/service_params/i18n.tpl"}
{$rate_limit= $service_turbo_limit.rate_limit}
{$condition_limit= $service_turbo_limit.condition_limit}

<div class="window" ctl="service_turbo_limit_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $service_turbo_limit.rate_limit_id}
				Редактирование альтернативного ограничения скорости
				{else}
				Новое альтернативное ограничение скорости
				{/if}
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal">
					<div class="row form-inner">
						<div class="col-md-12 col-sm-12">

							<form name="fm_service_turbo_limit">
								<input name="service_turbo_limit[rate_limit_id]" type="hidden" value="{$service_turbo_limit.rate_limit_id}" />
								<input name="service_turbo_limit[condition_limit_id]" type="hidden" value="{$service_turbo_limit.condition_limit_id}" />
								<input name="service_turbo_limit[service_id]" type="hidden" value="{$service_turbo_limit.service_id}" />
								<input name="__trim_input" type="hidden" value="1" />
	
								<div class="form-group">
									<label class="col-xs-4 control-label">Значение ограничения</label>
									<div class="col-xs-5">
										<input name="service_turbo_limit[rate_limit][value]" type="hidden" value="{$rate_limit.value}" >
										<input name="limit_value" type="text" class="form-control" value="{call name=print_transfer_rate rate=$rate_limit.value no_suffix=1}" validate="non-empty,integer,non-negative" >
									</div>
									<div class="col-xs-3">
										{call name=print_rate_multiplier rate=$rate_limit.value assign=rate_multiplier}
										<select name="limit_multiplier" class="form-control">
											<option {if $rate_multiplier == "1000000000"}selected{/if} value="1000000000">Гбит/с</option>
											<option {if $rate_multiplier == "1000000" || $rate_multiplier == "0"}selected{/if} value="1000000">Мбит/с</option>
											<option {if $rate_multiplier == "1000"}selected{/if} value="1000">Кбит/с</option>
											<option {if $rate_multiplier == "1"}selected{/if} value="1">бит/с</option>
										</select>
									</div>
								</div>

								<div class="form-group">
									<label class="col-xs-4 control-label">Класс трафика</label>
									<div class="col-xs-8">
										{foreach $service_inet_traffic_class as $id => $tc}
											{$checked= 0}
											{foreach $rate_limit.traffic_class as $ltc}
												{if $ltc.id == $id}{$checked= 1}{/if}
											{/foreach}
											{if $tc.active || $checked}
											<div>
												<label><input type="checkbox" name="service_turbo_limit[rate_limit][traffic_class][]"
												value="{$id}"{if $checked} checked{/if}
												> {$tc.name}</label>
											</div>
											{/if}
										{/foreach}
									</div>
								</div>

								<div class="form-group">
									<label class="col-xs-4 control-label">Условие включения</label>
									<div class="col-xs-8">
										<select name="service_turbo_limit[on_condition]" class="form-control"
										{if $service_turbo_limit.rate_limit_id}disabled{/if}>
											{foreach $on_condition as $id => $c}
											<option value="{$id}" off_condition='{$c.off_condition|@json_encode nofilter}'
											{if $id == $service_turbo_limit.on_condition}selected{/if} >{$c.name}</option>
											{/foreach}
										</select>
									</div>
								</div>

								<div class="tab-content" name="on_condition_panes">
	
									<div class="tab-pane" name="on_condition_1"></div>
									
									<div class="tab-pane" name="on_condition_2">
										<div class="form-group">
											<label class="col-xs-4 control-label">Время включения</label>
											<input name="service_turbo_limit[condition_limit][on_condition_time]" type="hidden" 
											value="{$service_turbo_limit.condition_limit.on_condition_time}">
											<div class="col-xs-5">
												<div class="input-group" name="on_condition_time" >
													<input name="on_condition_time" type="text" class="form-control" value="" >
													<span class="input-group-addon" >
														<a><i name="on_condition_time_btn" class="fa fa-calendar"></i></a>
													</span>
												</div>
											</div>
										</div>
									</div>
	
									<div class="tab-pane" name="on_condition_3">
										{$value= $condition_limit.value}
										<div class="form-group">
											<label class="col-xs-4 control-label">Значение ограничения</label>
											<div class="col-xs-5">
												<input name="service_turbo_limit[condition_limit][value]" type="hidden" value="{$value}" on_condition_limit_value>
												<input name="service_turbo_limit[condition_limit][action]" type="hidden" value="1">
												<input name="on_condition_limit_value" type="text" class="form-control" value="{call name=print_traffic traffic=$value no_suffix=1}" validate="non-empty,integer,non-negative">
											</div>
											<div class="col-xs-3">
												{call name=print_traffic_multiplier traffic=$value assign=traffic_multiplier}
												<select name="on_condition_limit_multiplier" class="form-control">
													<option {if $traffic_multiplier == "1073741824"}selected{/if} value="1073741824">Гбайт</option>
													<option {if $traffic_multiplier == "1048576" || $traffic_multiplier == "0"}selected{/if} value="1048576">Мбайт</option>
													<option {if $traffic_multiplier == "1024"}selected{/if} value="1024">Кбайт</option>
													<option {if $traffic_multiplier == "1"}selected{/if} value="1">байт</option>
												</select>
											</div>
										</div>
	
										<div class="form-group">
											<label class="col-xs-4 control-label">Класс трафика</label>
											<div class="col-xs-8">
												{foreach $service_inet_traffic_class as $id => $tc}
													{$checked= 0}
													{foreach $condition_limit.traffic_class as $ltc}
														{if $ltc.id == $id}{$checked= 1}{/if}
													{/foreach}
													{if $tc.active || $checked}
													<div>
														<label><input type="checkbox" name="service_turbo_limit[condition_limit][traffic_class][]"
														value="{$id}"{if $checked} checked{/if} on_condition_traffic_class
														> {$tc.name}</label>
													</div>
													{/if}
												{/foreach}
											</div>
										</div>
	
										<div class="form-group" on_condition_traffic_join>
											<label class="col-xs-4 control-label">Метод учета трафика</label>
											<input type="hidden" name="service_turbo_limit[condition_limit][traffic_join]" value="{$condition_limit.traffic_join}" >
											<div class="col-xs-8">
												<div>
													<label><input type="radio" name="on_condition_traffic_join" value="0"
													{if $condition_limit.traffic_join == 0} checked{/if}
													> {$service_inet_traffic_join[0].name}</label>
												</div>
												<div>
													<label><input type="radio" name="on_condition_traffic_join" value="1"
													{if $condition_limit.traffic_join == 1} checked{/if}
													> {$service_inet_traffic_join[1].name}</label>
												</div>
	
											</div>
										</div>
									</div>
									
									<div class="tab-pane" name="on_condition_4">
										<div class="form-group">
											<label class="col-xs-4 control-label">Прайс-лист</label>
											<div class="col-xs-8">
												<select name="service_turbo_limit[condition_limit][on_condition_pricelist]" class="form-control"
												>
													{foreach $pricelist as $id => $p}
													<option value="{$p.id}"
													{if $p.id == $service_turbo_limit.condition_limit.on_condition_pricelist}selected{/if} >{$p.name}</option>
													{/foreach}
												</select>
											</div>
										</div>

									</div>
										
								</div>
					
								<div class="form-group" name="off_condition">
									<label class="col-xs-4 control-label">Условие выключения</label>
									<div class="col-xs-8">
										<select name="service_turbo_limit[off_condition]" class="form-control"
										{if $service_turbo_limit.rate_limit_id}disabled{/if}>
											{foreach $off_condition as $id => $c}
											<option value="{$id}" on_condition='{$c.on_condition|@json_encode nofilter}'
											{if $id == $service_turbo_limit.off_condition}selected{/if} >{$c.name}</option>
											{/foreach}
										</select>
									</div>
								</div>								

								<div class="tab-content" name="off_condition_panes">
	
									<div class="tab-pane" name="off_condition_1"></div>
									
									<div class="tab-pane" name="off_condition_2">
										<div class="form-group">
											<label class="col-xs-4 control-label">Время выключения</label>
											<input name="service_turbo_limit[condition_limit][off_condition_time]" type="hidden" 
											value="{$service_turbo_limit.condition_limit.off_condition_time}">
											<div class="col-xs-5">
												<div class="input-group" name="off_condition_time" >
													<input name="off_condition_time" type="text" class="form-control" value="" >
													<span class="input-group-addon" >
														<a><i name="off_condition_time_btn" class="fa fa-calendar"></i></a>
													</span>
												</div>
											</div>
										</div>
									</div>
	
									<div class="tab-pane" name="off_condition_3">
										{$value= $condition_limit.value}
										<div class="form-group">
											<label class="col-xs-4 control-label">Значение ограничения</label>
											<div class="col-xs-5">
												<input name="service_turbo_limit[condition_limit][value]" type="hidden" value="{$value}" off_condition_limit_value>
												<input name="service_turbo_limit[condition_limit][action]" type="hidden" value="0">
												<input name="off_condition_limit_value" type="text" class="form-control" value="{call name=print_traffic traffic=$value no_suffix=1}" validate="non-empty,integer,non-negative">
											</div>
											<div class="col-xs-3">
												{call name=print_traffic_multiplier traffic=$value assign=traffic_multiplier}
												<select name="off_condition_limit_multiplier" class="form-control">
													<option {if $traffic_multiplier == "1073741824"}selected{/if} value="1073741824">Гбайт</option>
													<option {if $traffic_multiplier == "1048576" || $traffic_multiplier == "0"}selected{/if} value="1048576">Мбайт</option>
													<option {if $traffic_multiplier == "1024"}selected{/if} value="1024">Кбайт</option>
													<option {if $traffic_multiplier == "1"}selected{/if} value="1">байт</option>
												</select>
											</div>
										</div>
	
										<div class="form-group">
											<label class="col-xs-4 control-label">Класс трафика</label>
											<div class="col-xs-8">
												{foreach $service_inet_traffic_class as $id => $tc}
													{$checked= 0}
													{foreach $condition_limit.traffic_class as $ltc}
														{if $ltc.id == $id}{$checked= 1}{/if}
													{/foreach}
													{if $tc.active || $checked}
													<div>
														<label><input type="checkbox" name="service_turbo_limit[condition_limit][traffic_class][]"
														value="{$id}"{if $checked} checked{/if} off_condition_traffic_class
														> {$tc.name}</label>
													</div>
													{/if}
												{/foreach}
											</div>
										</div>
	
										<div class="form-group" off_condition_traffic_join>
											<label class="col-xs-4 control-label">Метод учета трафика</label>
											<input type="hidden" name="service_turbo_limit[condition_limit][traffic_join]" value="{$condition_limit.traffic_join}" >
											<div class="col-xs-8">
												<div>
													<label><input type="radio" name="off_condition_traffic_join" value="0"
													{if $condition_limit.traffic_join == 0} checked{/if}
													> {$service_inet_traffic_join[0].name}</label>
												</div>
												<div>
													<label><input type="radio" name="off_condition_traffic_join" value="1"
													{if $condition_limit.traffic_join == 1} checked{/if}
													> {$service_inet_traffic_join[1].name}</label>
												</div>
	
											</div>
										</div>
									</div>
										
									<div class="tab-pane" name="off_condition_4"></div>
								</div>


								<div class="form-group" style="margin-top:50px">
									<label class="col-xs-4 control-label">Приоритет</label>
									<div class="col-xs-2">
										<input name="service_turbo_limit[rate_limit][priority]" type="text" class="form-control"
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
							confirm="Вы действительно хотите удалить ограничение ?" 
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

