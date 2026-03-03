<div id="{$win_id}" class="window window-bg-dark modal-fullscreen" ctl="device_select_form">

	<div class="modal-dialog">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Список оборудования</h4>
			</div>

			<div class="modal-body">
				<form name="fm_device_select" >
					<input type="hidden" name="device_select[get_total]" value="1" />
					<input type="hidden" name="device_select[sort]" value="{$admin_settings.device_select.default_sort}" />
					<input type="hidden" name="device_select[sort_desc]" value="{$admin_settings.device_select.default_sort_desc}" />
					<input name="device_select[limit_offset]" type="hidden" value="0" />
					<input name="device_select[limit_rows]" type="hidden" value="{$admin_settings.device_select.default_limit_rows}" />

					<div name="select_params">
						<div name="top_line" 
						style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
						>Параметры выборки оборудования
							<a name="settings" class="btn btn-link pull-right" 
								style="margin-top: -6px; padding: 0; margin-right: 6px;">
								<i class="fa fa-gear" style="margin-right: 6px;color: #ccc;"></i>Настройки
							</a>
							<a name="add_device" class="btn btn-link pull-right" 
							   style="margin-top: -6px; padding: 0; margin-right: 26px;" >
								<i class="fa fa-plus fa-green" style="margin-right:8px;"></i>Новое оборудование
							</a>
						</div>
	
						<div class="form-horizontal form-inner-lrt2">
							<div class="row">
	
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">						
	
									<div class="form-group">
										<label class="col-xs-5 control-label">Схема сети</label>
										<div class="col-xs-7">
											<select name="device_select[map_id]" class="form-control">
												<option value="">любая</option>
												{foreach $map as $id => $m}
												<option value="{$m.id}">{$m.name}</option>
												{/foreach}
											</select>
										</div>
									</div>


									<div class="form-group">
										<label class="col-xs-5 control-label">IP-адрес/подсеть</label>
										<div class="col-xs-7">
											<input name="device_select[ip_range]" type="text" 
											class="form-control" value="" placeholder="любой"
											validate="ip-range">
										</div>
									</div>
	
									<div class="form-group">
										<label class="col-xs-5 control-label">Статус оборудования</label>
										<div class="col-xs-7">
											<select name="device_select[state]" class="form-control">
												<option value="">любой</option>
												{foreach $sensor_state as $id => $ds}
												<option value="{$id}">{$ds}</option>
												{/foreach}
											</select>
										</div>
									</div>
									
								</div>
		
	
	
		
								<div class="col-lg-5 col-md-6 col-sm-12 form-section">
															
									<div class="form-group">
										<label class="col-xs-5 control-label">Город</label>
										<div class="col-xs-7">
											<select name="device_select[address_city_id]" address="city" class="form-control addresspicker">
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
											<select name="device_select[address_street_id]" address="street" class="form-control addresspicker">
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
											<select name="device_select[address_building_id]" address="building" class="form-control addresspicker">
												<option value="0">любой</option>
												{foreach $building as $b}
												<option value="{$b.id}" {if $connection.building_id == $b.id}selected{/if}>{$b.name}</option>
												{/foreach}
											</select>
										</div>
										<label class="col-xs-2 control-label">Подъезд</label>
										<div class="col-xs-2">								
											<input name="device_select[address_entrance]" type="text" class="form-control" value=""  placeholder="любой">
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
													<label class="col-xs-5 control-label">Модель оборудования</label>
													<div class="col-xs-7">								
														<input name="device_select[sys_descr]" type="text" class="form-control" value="" placeholder="любая">
													</div>
												</div>
												
												<div class="form-group">
													<label class="col-xs-5 control-label"></label>
													<div class="col-xs-7">
														<!--input name="device_select[ip_not_null]" type="hidden" value="1"-->
														<div class="checkbox">
															<label><input name="device_select[ip_not_null]" type="checkbox" value="1" checked>Не выводить оборудование без IP-адреса</label>
														</div>
													</div>							
												</div>												
												
											</div>
											
											<div class="col-lg-5 col-md-6 col-sm-12 form-section">
												<div class="form-group">
													<label class="col-xs-5 control-label">Серийный номер</label>
													<div class="col-xs-7">								
														<input name="device_select[serial_number]" type="text" class="form-control" value="" placeholder="любой">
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
