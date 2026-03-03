<div id="{$win_id}" class="window modal-fullscreen" ctl="active_sessions_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Открытые сессии</h4>
			</div>

			<div class="modal-body">
				<form name="fm_active_sessions" >
					<input name="__trim_input" type="hidden" value="1" >
					<input name="report[get_total]" type="hidden" value="1" >
					<input name="report[limit_offset]" type="hidden" value="0">
					<input name="report[limit_rows]" type="hidden" value="10">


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
					
					<div class="form-horizontal form-inner-lrt2">
						<div class="row">
	
							<div class="col-lg-5 col-md-6 col-sm-12 form-section">
								<div class="form-group row">
									<label class="col-xs-5 control-label">IP / Логин / MAC</label>
									<div class="col-xs-7">
										<input name="report[value]" type="text" class="form-control" value="" placeholder="любой" >
									</div>
								</div>
							</div>
							
							<div class="col-lg-5 col-md-6 col-sm-12 form-section">					
								<div class="form-group row">
									<label class="col-xs-5 control-label">IP оборудования доступа (NAS)</label>
									<div class="col-xs-7">
										<input name="report[nas_ip]" type="text" class="form-control" value="" placeholder="любой" >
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
												<label class="col-xs-5 control-label">Тип сессии</label>
												<div class="col-xs-7">
													<select name="report[session_type]" class="form-control" >
														<option value="0">любой</option>
														<option value="1">Интернет</option>
														<option value="2">Блокировка</option>
														<option value="3">Гостевая</option>
													</select>
												</div>
											</div>
										</div>
										
										<div class="col-lg-5 col-md-6 col-sm-12 form-section">					
											<div class="form-group row">
												<label class="col-xs-5 control-label">Агент</label>
												<div class="col-xs-7">
													<select name="report[agent_id]" class="form-control" >
														<option value="">любой</option>
														{foreach $agent as $id => $a}
														{if $a.authorization}
															<option value="{$id}" >{$a.name}</option>
														{/if}
														{/foreach}
													</select>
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
					
					<div name="select_result"></div>
				
				</form>
			</div>
		</div>
	</div>
</div>
