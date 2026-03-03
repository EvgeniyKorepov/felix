<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="service_phone_session_history_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">История телефонных соединений</h4>
			</div>

			<div class="modal-body">

				<form name="fm_session_history">
					<input name="session_history[get_total]" type="hidden" value="1">
					<input name="session_history[limit_offset]" type="hidden" value="0">
					<input name="session_history[limit_rows]" type="hidden" value="10">

				<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки телефонных соединений
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
						</div>
						
						<div class="form-horizontal form-inner-lrt2">

							<div class="row">

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								
									<div class="form-group row">
										<label class="col-xs-5 control-label">Период</label>
										<input name="session_history[period_from]" type="hidden" value="" >
										<input name="session_history[period_to]" type="hidden" value="" >
										<div class="col-xs-7">
											<div name="datepicker_period" class="input-group input-daterange">
												<input name="period_from" type="text" class="form-control" value="">
												<span class="input-group-addon">по</span>
												<input name="period_to" type="text" class="form-control" value="">
											</div>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Вызывающий абонент</label>
										<div class="col-xs-7">
											<input name="session_history[a_number]" type="text" class="form-control" placeholder="любой" >
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Вызываемый абонент</label>
										<div class="col-xs-7">
											<input name="session_history[b_number]" type="text" class="form-control" placeholder="любой" >
										</div>
									</div>


								</div>

								<div class="col-lg-5 col-md-6 col-sm-12 form-section">

									<div class="form-group">
										<label class="col-xs-5 control-label">Результат тарификации</label>
										<div class="col-xs-7">
											<select name="session_history[status]" type="text" class="form-control" >
												<option value="">любой</option>
												<option value="2" >Только протарифицированные</option>
												<option value="-1" >Только ошибки тарификации</option>
											</select>
										</div>
									</div>

									<div class="form-group">
										<label class="col-xs-5 control-label">Тарифная зона</label>
										<div class="col-xs-7">
											<select name="session_history[zone_id]" type="text" class="form-control" >
												<option value="">любая</option>
												{foreach $zone as $z}
													<option value="{$z.id}">
													{$z.name}{if $z.comment} ($z.comment){/if}
													</option>
												{/foreach}
											</select>
										</div>
									</div>

								</div>

								<div class="col-xs-12">
									<div style="border-bottom: 1px solid #d7d7d7;margin-top: 15px;margin-left: -30px;margin-right: -30px;margin-bottom: 25px;"></div>
								</div>

								<div class="col-lg-10 col-md-12 col-sm-12 form-section">
									<div class="form-inline">
										<input name="btn_select" type="button" style="margin-top:2px;" class="btn btn-ok pull-right" value="Выбрать" />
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
