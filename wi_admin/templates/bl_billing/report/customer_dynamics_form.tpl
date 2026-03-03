
<div id="{$win_id}" class="window modal-fullscreen" ctl="customer_dynamics_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Динамика абонентской базы</h4>
			</div>

			<div class="modal-body">
				<form name="fm_customer_dynamics" >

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
								<div class="col-xs-7">
									<div class="input-group" style="width:100%">
										<span class="input-group-btn" style="width:70%;min-width:235px">
											<select name="report[type]" class="form-control" >
												<option value="customer_dynamics">Динамика абонентской базы</option>
												<option value="account_dynamics">Динамика учетных записей</option>
												<option value="new_customer_dynamics">Динамика подключений</option>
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

									<div class="col-lg-5 col-md-6 col-sm-12 form-section" report_type="customer_dynamics">
										<div class="form-group">
											<label class="col-xs-5 control-label">Тип абонента</label>
											<div class="col-xs-7">
												<select name="report[customer_type]" class="form-control">
													<option value="">любой</option>
													{foreach $customer_type as $id => $ct}
														<option value="{$id}">{$ct.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
										<div class="form-group">
											<label class="col-xs-5 control-label">Режим отображения</label>
											<div class="col-xs-7">
												<select name="report[delta_mode]" class="form-control">
													<option value="0">Абсолютные значения</option>
													<option value="1">Дельты</option>
												</select>
											</div>
										</div>
									</div>

									<div class="col-lg-5 col-md-6 col-sm-12 form-section" report_type="new_customer_dynamics">
										<div class="form-group">
											<label class="col-xs-5 control-label">Тип абонента</label>
											<div class="col-xs-7">
												<select name="report[customer_type]" class="form-control">
													<option value="">любой</option>
													{foreach $customer_type as $id => $ct}
														<option value="{$id}">{$ct.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
									</div>

									<div class="col-lg-5 col-md-6 col-sm-12 form-section" report_type="account_dynamics">
										<div class="form-group">
											<label class="col-xs-5 control-label">Тип учетной записи</label>
											<div class="col-xs-7">
												<select name="report[account_type]" class="form-control">
													<option value="">любой</option>
													{foreach $account_type as $id => $at}
														<option value="{$id}">{$at.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
										
										<div class="form-group">
											<label class="col-xs-5 control-label">Договор - Прайс-лист</label>
											<div class="col-xs-7">
												<select name="report[pricelist_id]" class="form-control">
													<option value="">любой</option>
													{foreach $pricelist as $p}
													<option value="{$p.id}">{$p.contract.num} - {$p.name}</option>
													{/foreach}
												</select>
											</div>
										</div>									

									</div>
									
									<div class="col-lg-5 col-md-6 col-sm-12 form-section" report_type="account_dynamics">
									</div>

									<div class="col-lg-5 col-md-6 col-sm-12 form-section">
										<div class="form-group">
											<label class="col-xs-5 control-label">Город</label>
											<div class="col-xs-7">
												<select name="report[address_city_id]" address="city" class="form-control addresspicker">
													<option value="0">любой</option>
													{foreach $city as $c}
													<option value="{$c.id}" {if $connection.city_id == $c.id}selected{/if}>{$c.name}</option>
													{/foreach}
												</select>
											</div>
										</div>
										<div class="form-group">
											
											<label class="col-xs-5 control-label"><a class="btn-link" style="margin-right:18px"><i class="fa fa-search"></i></a>Улица</label>
											<div class="col-xs-7">
												<select name="report[address_street_id]" address="street" class="form-control addresspicker">
													<option value="0">любая</option>
													{foreach $street as $s}
													<option value="{$s.id}" {if $connection.street_id == $s.id}selected{/if}>{$s.name}</option>
													{/foreach}
												</select>
												
											</div>
										</div>
										<div class="form-group">
											<label class="col-xs-5 control-label">Дом</label>
											<div class="col-xs-7">
												<select name="report[address_building_id]" address="building" class="form-control addresspicker">
													<option value="0">любой</option>
													{foreach $building as $b}
													<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
													{/foreach}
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
