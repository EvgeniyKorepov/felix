{include file="service_inet/service_params/i18n.tpl"}
<div class="window" ctl="service_inet_limit_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $service_inet_limit.id}
				Редактирование ограничения
				{else}
				Новое ограничение
				{/if}
				</h4>
			</div>

			<div class="modal-body">
				<div class="form-horizontal">
					<div class="row form-inner">
						<div class="col-md-12 col-sm-12">

							<form name="fm_service_inet_limit">
								<input name="service_inet_limit[id]" type="hidden" value="{$service_inet_limit.id}" />
								<input name="service_inet_limit[service_id]" type="hidden" value="{$service.id}" />
								<input name="__trim_input" type="hidden" value="1" />
	
								<div class="form-group">
									<label class="col-xs-4 control-label">Тип ограничения</label>
									<div class="col-xs-8">
										<input type="hidden" name="service_inet_limit[limit_type_id]" value="{$service_inet_limit.limit_type_id}">
										<select name="service_inet_limit[limit_type_id]" class="form-control" {if $service_inet_limit.id}disabled{/if}>
											{foreach $service_inet_limit_type as $id => $limit_type}
											<option value="{$id}" overlimit_action="{$limit_type.overlimit_action}"
												{if $id == $service_inet_limit.limit_type_id}selected{/if}>{$limit_type.name}</option>
											{/foreach}
										</select>
									</div>
								</div>
							</form>

							<div class="tab-content" name="limit_type_panes">

								<div class="tab-pane" name="limit_type_1">
									<div class="form-group">
										<label class="col-xs-4 control-label">Значение ограничения</label>
										<div class="col-xs-5">
											<input name="service_inet_limit[value]" type="hidden" value="{$service_inet_limit.value}" >
											<input name="limit_value" type="text" class="form-control" value="{call name=print_transfer_rate rate=$service_inet_limit.value no_suffix=1}" validate="non-empty,integer,non-negative" >
										</div>
										<div class="col-xs-3">
											{call name=print_rate_multiplier rate=$service_inet_limit.value assign=rate_multiplier}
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
												{foreach $service_inet_limit.traffic_class as $ltc}
													{if $ltc.id == $id}{$checked= 1}{/if}
												{/foreach}
												{if $tc.active || $checked}
												<div>
													<label><input type="checkbox" name="service_inet_limit[traffic_class_id][]"
													value="{$id}"{if $checked} checked{/if}
													> {$tc.name}</label>
												</div>
												{/if}
											{/foreach}
										</div>
									</div>
									
									<input name="service_inet_limit[overlimit_action_id]" type="hidden" value="0" />

									<div class="form-group" style="margin-top:50px">
										<label class="col-xs-4 control-label">Приоритет</label>
										<div class="col-xs-2">
											<input name="service_inet_limit[priority]" type="text" class="form-control"
											value="{$service_inet_limit.priority}" validate="non-empty,integer,non-negative">
										</div>
									</div>


								</div>


								<div class="tab-pane" name="limit_type_2">

									<div class="form-group">
										<label class="col-xs-4 control-label">Значение ограничения</label>
										<div class="col-xs-5">
											<input name="service_inet_limit[value]" type="hidden" value="{$service_inet_limit_value.value}">
											<input name="limit_value" type="text" class="form-control" value="{call name=print_traffic traffic=$service_inet_limit.value no_suffix=1}" validate="non-empty,integer,non-negative">
										</div>
										<div class="col-xs-3">
											{call name=print_traffic_multiplier traffic=$service_inet_limit.value assign=traffic_multiplier}
											<select name="limit_multiplier" class="form-control">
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
												{foreach $service_inet_limit.traffic_class as $ltc}
													{if $ltc.id == $id}{$checked= 1}{/if}
												{/foreach}
												{if $tc.active || $checked}
												<div>
													<label><input type="checkbox" name="service_inet_limit[traffic_class_id][]"
													value="{$id}"{if $checked} checked{/if}
													> {$tc.name}</label>
												</div>
												{/if}
											{/foreach}
										</div>
									</div>

									<div class="form-group" name="traffic_join">
										<label class="col-xs-4 control-label">Метод учета трафика</label>
										<div class="col-xs-8">
											<div>
												<label><input type="radio" name="service_inet_limit[traffic_join]" value="0"
													{if $service_inet_limit.traffic_join == 0} checked{/if}
												> {$service_inet_traffic_join[0].name}</label>
											</div>
											<div>
												<label><input type="radio" name="service_inet_limit[traffic_join]" value="1"
													{if $service_inet_limit.traffic_join == 1} checked{/if}
												> {$service_inet_traffic_join[1].name}</label>
											</div>

										</div>
									</div>


									<div class="form-group">
										<label class="col-xs-4 control-label">Действие при превышении ограничения</label>
										<div class="col-xs-8">
											<select name="service_inet_limit[overlimit_action_id]" class="form-control" >
											{foreach $service_inet_overlimit_action as $id => $a}
												<option value="{$id}" param_name="{$a.param_name}" {if $service_inet_limit.overlimit_action_id == $id} selected{/if}>{$a.name}</option>
											{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group" name="overlimit_action_name">
										<label class="col-xs-4 control-label"></label>
										<div class="col-xs-8">
											<div class="input-group">
												<input name="service_inet_limit[overlimit_param]" type="text" class="form-control" value="{$service_inet_limit.overlimit_param}" validate="non-empty,number,non-negative" >
												<span class="input-group-addon">{$currency[$service.currency].sign}</span>
											</div>
										</div>
									</div>

								</div>


								<div class="tab-pane" name="limit_type_3">

									<input name="service_inet_limit[traffic_class_id]" type="hidden" value="-1" >
									<div class="form-group">
										<label class="col-xs-4 control-label">Значение ограничения</label>
										<div class="col-xs-5">
											<input name="service_inet_limit[value]" type="hidden" value="{$service_inet_limit.value}">
											<input name="limit_value" type="text" class="form-control" value="{call name=print_time time=$service_inet_limit.value no_suffix=1}" validate="non-empty,integer,non-negative">
										</div>
										<div class="col-xs-3">
											{call name=print_time_multiplier time=$service_inet_limit.value assign=time_multiplier}
											<select name="limit_multiplier" class="form-control">
												<option {if $time_multiplier == "86400"}selected{/if} value="86400">д</option>
												<option {if $time_multiplier == "3600" || $time_multiplier == "0"}selected{/if} value="3600">ч</option>
												<option {if $time_multiplier == "60"}selected{/if} value="60">мин</option>
												<option {if $time_multiplier == "1"}selected{/if} value="1">сек</option>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-4 control-label">Действие при превышении ограничения</label>
										<div class="col-xs-8">
											<select name="service_inet_limit[overlimit_action_id]" class="form-control" >
											{foreach $service_inet_overlimit_action as $id => $a}
												<option value="{$id}" param_name="{$a.param_name}" {if $service_inet_limit.overlimit_action_id == $id} selected{/if}>{$a.name}</option>
											{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group" name="overlimit_action_name">
										<label class="col-xs-4 control-label"></label>
										<div class="col-xs-8">
											<div class="input-group">
												<input name="service_inet_limit[overlimit_param]" type="text" class="form-control" value="{$service_inet_limit.overlimit_param}" validate="non-empty,number,non-negative">
												<span class="input-group-addon">{$currency[$service.currency].sign}</span>
											</div> 
										</div>
									</div>

								</div>



								<div class="tab-pane" name="limit_type_4">

									<input name="service_inet_limit[traffic_class_id]" type="hidden" value="-1" >
									<div class="form-group">
										<label class="col-xs-4 control-label">Значение ограничения</label>
										<div class="col-xs-5">
											<input name="service_inet_limit[value]" type="hidden" value="{$service_inet_limit.value}">
											<input name="limit_value" type="text" class="form-control" value="{call name=print_time time=$service_inet_limit.value no_suffix=1}" validate="non-empty,integer,non-negative">
										</div>
										<div class="col-xs-3">
											{call name=print_time_multiplier time=$service_inet_limit.value assign=time_multiplier}
											<select name="limit_multiplier" class="form-control">
												<option {if $time_multiplier == "86400"}selected{/if} value="86400">д</option>
												<option {if $time_multiplier == "3600" || $time_multiplier == "0"}selected{/if} value="3600">ч</option>
												<option {if $time_multiplier == "60"}selected{/if} value="60">мин</option>
												<option {if $time_multiplier == "1"}selected{/if} value="1">сек</option>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-4 control-label">Действие при превышении ограничения</label>
										<div class="col-xs-8">
											<select name="service_inet_limit[overlimit_action_id]" class="form-control" >
											{foreach $service_inet_overlimit_action as $id => $a}
												<option value="{$id}" param_name="{$a.param_name}" {if $service_inet_limit.overlimit_action_id == $id} selected{/if}>{$a.name}</option>
											{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group" name="overlimit_action_name">
										<label class="col-xs-4 control-label"></label>
										<div class="col-xs-8">
											<div class="input-group">
												<input name="service_inet_limit[overlimit_param]" type="text" class="form-control" value="{$service_inet_limit.overlimit_param}" validate="non-empty,number,non-negative">
												<span class="input-group-addon">{$currency[$service.currency].sign}</span>
											</div>
										</div>
									</div>

								</div>
							</div>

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

