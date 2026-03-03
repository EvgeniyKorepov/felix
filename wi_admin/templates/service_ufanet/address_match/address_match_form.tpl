<div id="{$win_id}" class="window modal-fullscreen" ctl="service_ufanet_address_match_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Таблица соответствия адресов &quot;Ufanet&quot;</h4>
			</div>

			<div class="modal-body">
				<form name="fm_address_match" >
					<input name="__trim_input" type="hidden" value="1" >
					<input name="address_match[get_total]" type="hidden" value="1" >
					<input name="address_match[limit_offset]" type="hidden" value="0">
					<input name="address_match[limit_rows]" type="hidden" value="10">


					<div name="select_params">
							<div name="top_line" 
							style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
							>Параметры выборки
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
									<label class="col-xs-5 control-label">Подключение к сервису</label>
									<div class="col-xs-7">
										<select name="address_match[ufanet_config_id]" class="form-control" >
											<option value="">любое</option>
											{foreach $ufanet_config as $id => $mc}
												<option value="{$id}">{$mc.name|escape}</option>
											{/foreach}
										</select>
									</div>
								</div>
							</div>
							
							<div class="col-lg-5 col-md-6 col-sm-12 form-section">					
								<div class="form-group row">
									<label class="col-xs-5 control-label">Соответствие адреса</label>
									<div class="col-xs-7">
										<select name="address_match[matched]" class="form-control" >
											<option value="">любое</option>
											<option value="0">Нет соответствия</option>
											<option value="1">Есть соответствие</option>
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
										<div class="form-group row">
											<label class="col-xs-5 control-label">Обновить адреса с сервера Ufanet</label>
											<div class="col-xs-7">
												<select name="address_match[force_update]" class="form-control" >
													<option value="">Нет, использовать кэш</option>
													<option value="1">Да, обновить</option>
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
