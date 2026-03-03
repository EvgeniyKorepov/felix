<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="work_order_select_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Список заказ-нарядов</h4>
			</div>

			<div class="modal-body">
				<form name="fm_work_order_select" >
					<input type="hidden" name="work_order_select[get_total]" value="1" />
					<input type="hidden" name="work_order_select[sort]" value="{$admin_settings.work_order_select.default_sort}" />
					<input type="hidden" name="work_order_select[sort_desc]" value="{$admin_settings.work_order_select.default_sort_desc}" />
					<input name="work_order_select[limit_offset]" type="hidden" value="0" />
					<input name="work_order_select[limit_rows]" type="hidden" value="{$admin_settings.work_order_select.default_limit_rows}" />

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки заказ-нарядов
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>
	
						<div class="form-horizontal form-inner-lrt2">
							<div class="row">
	
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">						
	
									<div class="form-group">
										<label class="col-xs-5 control-label">Статус заказ-наряда</label>
										<div class="col-xs-7">
											<select name="work_order_select[work_order_status_id]" class="form-control">
												<option value="">любой</option>
												{foreach $work_order_status as $wos}
												<option value="{$wos.id}">{$wos.name}</option>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Ответственный</label>
										<div class="col-xs-7">
											<select name="work_order_select[worker_id]" class="form-control">
												<option value="">любой</option>
												{foreach $worker as $w}
													<option value="{$w.id}">{$w.name}{if $w.comment} ({$w.comment}){/if}</option>
												{/foreach}

												{foreach $worker_group as $wg}
													<optgroup label="{$wg.name}">
													{foreach $wg.worker as $w}
														<option value="{$w.id}">{$w.name}{if $w.comment} ({$w.comment}){/if}</option>
													{/foreach}
													</optgroup>
												{/foreach}
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Дата работ</label>
										<input name="work_order_select[date_start_from]" type="hidden" value="" >
										<input name="work_order_select[date_start_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_period" class="input-group input-daterange">
												<input name="period_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="period_to" type="text" class="form-control" value="">
											</div>
										</div>
									</div>

																
								</div>
		
	
	
		
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
															
									<div class="form-group">
										<label class="col-xs-5 control-label">Город</label>
										<div class="col-xs-7">
											<select name="work_order_select[address_city_id]" address="city" class="form-control addresspicker">
												<option value="0">любой</option>
												{foreach $city as $c}
												<option value="{$c.id}" {if $connection.city_id == $c.id}selected{/if}>{$c.name}</option>
												{/foreach}
											</select>
										</div>
									</div>
									<div class="form-group">
										
										<label class="col-xs-5 control-label">Улица</label>
										<div class="col-xs-7">
											<select name="work_order_select[address_street_id]" address="street" class="form-control addresspicker">
												<option value="0">любая</option>
												{foreach $street as $s}
												<option value="{$s.id}" {if $connection.street_id == $s.id}selected{/if}>{$s.name}</option>
												{/foreach}
											</select>
											
										</div>
										<div style="position:absolute; right:0; margin-top:5px;">
											<a name="search_address" class="btn-link" style="margin-right:18px"><i class="fa fa-search"></i></a>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-5 control-label">Дом</label>
										<div class="col-xs-3">
											<select name="work_order_select[address_building_id]" address="building" class="form-control addresspicker">
												<option value="0">любой</option>
												{foreach $building as $b}
												<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
												{/foreach}
											</select>
										</div>
										<label class="col-xs-2 control-label">Номер кв.</label>
										<div class="col-xs-2">								
											<input name="work_order_select[address_number]" type="text" class="form-control" value=""  placeholder="любой">
										</div>
									</div>
								</div>
	
								<div class="col-xs-12">
									<div class="collapse-ctl" expanded="0">
										<a>Дополнительные параметры<i class="fa fa-chevron-down"></i></a>
									</div>
									<div class="collapse-data">
										<div class="row">
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
											
												<div class="form-group">
													<label class="col-xs-5 control-label">Тип работ</label>
													<div class="col-xs-7">
														<select name="work_order_select[task_id]" class="form-control">
															<option value="">любой</option>
															{foreach $task as $t}
																<option value="{$t.id}" >{$t.name}{if $t.comment} ({$t.comment}){/if}</option>
															{/foreach}

															{foreach $task_group as $tg}
																<optgroup label="{$tg.name}">
																{foreach $tg.task as $t}
																	<option value="{$t.id}" >{$t.name}{if $t.comment} ({$t.comment}){/if}</option>
																{/foreach}
																</optgroup>
															{/foreach}
														</select>
													</div>
												</div>
											
											
											</div>
											
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												<div class="form-group">
													<label class="col-xs-5 control-label"></label>
													<div class="col-xs-7">
														<input name="btn_print_form" type="button" class="btn btn-close" value="Печать выбранных заказ-нарядов" style="width: 100%" />
													</div>
												</div>
											</div>
										</div>
	
	
									</div>
									<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;"></div>
								</div>
	
	
								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Выбрать" />
										<a name="select_reset" class="btn btn-link pull-right" style="margin-right: 180px; margin-top: 1px;">
											<i class="fa fa-eraser"></i>Очистить
										</a>

									</div>
								</div>
	
							</div>
		
						</div>
					</div>
	
	
					<div name="select_result"></div>
				</form>
			</div>	<!-- /modal-body -->

		</div>  <!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
