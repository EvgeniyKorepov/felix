<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="sorm_log_select_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">История выгрузок</h4>
			</div>

			<div class="modal-body">
				<form name="fm_log_select" >
					<input type="hidden" name="log_select[get_total]" value="1" />
					<input type="hidden" name="log_select[sort]" value="{$admin_settings.sorm_log_select.default_sort}" />
					<input type="hidden" name="log_select[sort_desc]" value="{$admin_settings.sorm_log_select.default_sort_desc}" />
					<input name="log_select[limit_offset]" type="hidden" value="0" />
					<input name="log_select[limit_rows]" type="hidden" value="{$admin_settings.sorm_log_select.default_limit_rows}" />
					
					<input name="log_select[date_close]" type="hidden" value="" >

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки из истории выгрузок
							<a name="settings" class="btn btn-link pull-right disabled" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
							<a name="manual_upload" class="btn btn-link pull-right" 
							   style="margin-top: -6px; padding: 0; margin-right: 26px;" >
								<i class="fa fa-upload" style="margin-right:8px;"></i>Ручная выгрузка
							</a>
						</div>
	
						<div class="form-horizontal form-inner-lrt2">
							<div class="row">
	
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">						

									<div log_select_mode="period" class="form-group row">
										<label class="col-xs-5 control-label">Период</label>
										<input name="log_select[period_from]" type="hidden" value="" >
										<input name="log_select[period_to]" type="hidden" value="" >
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
										<label class="col-xs-5 control-label">Статус выгрузки</label>
										<div class="col-xs-7">
											<select name="log_select[status]" type="text" class="form-control" >
												<option value="">любой</option>
												{foreach $upload_status as $id => $s}
												<option value="{$id}">{$s}</option>
												{/foreach}
											</select>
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
													<label class="col-xs-5 control-label">Подключение к ИС СОРМ-3</label>
													<div class="col-xs-7">
														<select name="log_select[system_id]" class="form-control">
															<option value="" >любое</option>
															{foreach $sorm_system as $id => $ss}
															<option value="{$id}">{if $ss.name}{$ss.name|escape}{else}ИС СОРМ-3{/if}</option>
															{/foreach}
														</select>
													</div>
												</div>

											</div>
											
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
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
