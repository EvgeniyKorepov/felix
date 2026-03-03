
{if !$report.traffic_class}{$report.traffic_class=[1,2]}{/if}

<div id="{$win_id}" class="window modal-fullscreen" ctl="summary_traffic_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Отчет по трафику</h4>
			</div>

			<div class="modal-body">
				<form name="fm_summary_traffic" >

				<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры отчета
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>
				</div>
				
				<div class="form-horizontal form-inner">
					<div class="row">

						<div class="col-lg-5 col-md-7 col-sm-12 form-section">
							<div class="form-group row">
								<label class="col-xs-5 control-label">Тип отчета</label>
								<input name="report[name]" type="hidden" value="" >
								<div class="col-xs-7">
									<div class="input-group" style="width:100%">
										<span class="input-group-btn" style="width:70%;min-width:235px">
											<select name="report[type]" class="form-control" >
												<option value="summary_traffic">Суммарный трафик</option>
											</select>
										</span>
										<span class="input-group-btn" style="width:30%;min-width:130px">
											<select name="report[interval]" class="form-control" >
												<option value="day">по дням</option>
												<option value="month">по месяцам</option>
											</select>
										</span>
									</div>
								</div>
							</div>
						</div>
						
						<div class="col-lg-5 col-md-5 col-sm-12 form-section">					
							<div class="form-group row">
								<label class="col-xs-5 control-label">Период</label>
								<input name="report[period_from]" type="hidden" value="" >
								<input name="report[period_to]" type="hidden" value="" >
								<div class="col-xs-7">
									<div name="datepicker_period" class="input-group date">
										<input name="period_from" type="text" class="form-control" value="">
										<span class="input-group-addon">по</span>
										<input name="period_to" type="text" class="form-control" value="">
									</div>
								</div>
							</div>
						</div>

						<div class="col-xs-12">
							<div class="collapse-ctl" expanded="0">
								<a>Дополнительные параметры<i class="fa fa-chevron-down"></i></a>
							</div>
							<div class="collapse-data">
								<div class="row">

									<div class="col-lg-5 col-md-7 col-sm-12 form-section" report_type="summary_traffic">
										<div class="form-group">
											<label class="col-xs-5 control-label">Классы трафика</label>
											<div class="col-xs-7">
												<select name="report[traffic_class][]" multiple="multiple" class="form-control multiselect">
													{foreach $service_inet_traffic_class as $id => $tc}
														{$selected= 0}
															{foreach $report.traffic_class as $rtc}
																{if $rtc == $id}{$selected= 1}{/if}
															{/foreach}
														{if $tc.active || $selected}
														<option value="{$id}" {if $selected}selected{/if}>{$tc.name}</option>
														{/if}
													{/foreach}
												</select>
											</div>
										</div>
									</div>

									<div class="col-lg-5 col-md-5 col-sm-12 form-section" report_type="summary_traffic">
										<div class="form-group">
											<label class="col-xs-5 control-label">Единица измерения трафика</label>
											<div class="col-xs-7">
												<select name="report[traffic_unit]" class="form-control">
													<option value="">выбирать автоматически</option>
													<option value="0"  short="Б" num="1">байт</option>
													<option value="10" short="КБ" num="1024">Килобайт</option>
													<option value="‭2‬0" short="МБ" num="1048576">Мегабайт</option>
													<option value="‭3‬0" short="ГБ" num="1073741824">Гигабайт</option>
													<option value="4‬0" short="ТБ" num="1099511627776">Терабайт</option>
													<option value="5‬0" short="ПБ" num="1125899906842624">Петабайт</option>
												</select>
											</div>
										</div>
									</div>

								</div>
							</div>
							<div style="border-bottom: 1px solid #d7d7d7;float: right;margin-top: -25px;position: absolute;left: 245px;right: -15px;">
							</div>
						</div>


						<div class="col-lg-10 col-md-12 col-sm-12 form-section">
							<div class="form-inline">
								<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Сформировать отчет" />
							</div>
						</div>
					</div>
				</div>
				
				<div name="select_result"></div>
				
				</form>
			</div>
		</div>
	</div>
</div>
