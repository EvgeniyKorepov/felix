
<div id="{$win_id}" class="window modal-fullscreen" ctl="payment_distribution_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Распределение платежей</h4>
			</div>

			<div class="modal-body">
				<form name="fm_payment_distribution" >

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

						<div class="col-lg-5 col-md-6 col-sm-12 form-section">
							<div class="form-group row">
								<label class="col-xs-5 control-label">Тип отчета</label>
								<input name="report[name]" type="hidden" value="" >
								<input name="report[oper]" type="hidden" value="0" >
								<div class="col-xs-7">
									<div class="input-group" style="width:100%">
										<span class="input-group-btn" style="width:70%;min-width:235px">
											<select name="report[type]" class="form-control" >
												<option value="pay_in_distribution" oper="1">Распределение пополнений</option>
												<!--option value="pay_out_distribution" oper="-1">Распределение списаний</option-->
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
						
						<div class="col-lg-5 col-md-6 col-sm-12 form-section">					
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
									<div class="col-lg-5 col-md-6 col-sm-12 form-section">
										<div class="form-group" report_type="pay_in_distribution">
											<label class="col-xs-5 control-label">Тип платежа</label>
											<input type="hidden" name="report[virtual_money]" value="" />
											<div class="col-xs-7">
												<select name="report[payment_type_id]" type="text" class="form-control" >
													<option value="0">любой</option>
													<option value="0" virtual_money="0" selected>Только реальные</option>
													<option value="0" virtual_money="1">Только виртуальные</option>
													{for $virtual_money= 0 to 1}												
														{if !$virtual_money}<optgroup label="Реальные">
														{else}<optgroup label="Виртуальные">
														{/if}
														{foreach $payment_type as $pt}
														{if $pt.virtual_money == $virtual_money && $pt.oper == 1}
														<option value="{$pt.id}">{$pt.name}</option>
														{/if}
														{/foreach}
														</optgroup>
													{/for}
												</select>
											</div>
										</div>

										<div class="form-group" report_type="pay_out_distribution">
											<label class="col-xs-5 control-label">Тип платежа</label>
											<div class="col-xs-7">
												<select name="report[payment_type_id]" type="text" class="form-control" >
													<option value="0">любой</option>
													<option value="0" virtual_money="0" selected>Только реальные</option>
													<option value="0" virtual_money="1">Только виртуальные</option>
													{for $virtual_money= 0 to 1}												
														{if !$virtual_money}<optgroup label="Реальные">
														{else}<optgroup label="Виртуальные">
														{/if}
														{foreach $payment_type as $pt}
														{if $pt.virtual_money == $virtual_money && $pt.oper == -1}
														<option value="{$pt.id}">{$pt.name}</option>
														{/if}
														{/foreach}
														</optgroup>
													{/for}
												</select>
											</div>
										</div>

									</div>

									<div class="col-lg-5 col-md-6 col-sm-12 form-section" >
										<div class="form-group">
											<label class="col-xs-5 control-label">Валюта платежа</label>
											<div class="col-xs-7">
												<select name="report[currency]" type="text" class="form-control" >
													{foreach $currency as $id => $c}
														{if $c.active}
														<option sign="{$c.sign}" value="{$id}" 
															{if $c.default}selected{/if}
														>
														{$c.name}
														</option>
														{/if}
													{/foreach}
												</select>
											</div>
										</div>
										<div class="form-group">
											<label class="col-xs-5 control-label">Режим округления сумм</label>
											<div class="col-xs-7">
												<select name="report[payment_unit]" class="form-control">
													<option value="">выбирать автоматически</option>
													<option value="0"  short="" num="1">Не округлять</option>
													<option value="1" short="Т" num="1000">Округлять до тысяч</option>
													<option value="‭2" short="М" num="1000000">Округлять до миллионов</option>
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
