<div class="window" ctl="map_settings_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_map_settings">
				<input name="map[id]" type="hidden" value="{$map.id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Настройки отображения схемы ВОЛС
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-3 control-label">Источник карты</label>
								<div class="col-xs-8">
									<select name="map_settings[map_source]" class="form-control">
										<!--option>&nbsp;</option-->
										{foreach $map_source as $id => $s}
										{$selected=0}
										{if $map_settings.map_source == $id}{$selected=1}{/if}
										{if $map_settings.map_source == '' && $s.default == 1}{$selected=1}{/if}
										<option value="{$id}" {if $selected}selected{/if}>{$s.name}</option>
										{/foreach}
									</select>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-3 control-label"></label>
								<div class="col-xs-8">
									<div class="checkbox">
										<label>
											<input name="map_settings[watch_location]" type="hidden" value="0">
											<input name="map_settings[watch_location]" type="checkbox" value="1" 
												   {if $map_settings.watch_location == 1}checked{/if}
												   >Отображать текущую позицию
										</label>
									</div>
								</div>
							</div>		
							

							<div class="row">
								<div class="col-sm-12">
									<div class="catalog-section-header2">Отображение объектов на карте</div>
								</div>
							</div>							
							
							<div class="form-group">
								<label class="col-xs-3 control-label"></label>
								<div class="col-xs-8">
									<div class="checkbox">
										<label>
											<input name="map_settings[show_node_num]" type="hidden" value="0">
											<input name="map_settings[show_node_num]" type="checkbox" value="1" 
												   {if $map_settings.show_node_num == 1}checked{/if}
												   >Отображать номера объектов
										</label>
									</div>
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-3 control-label"></label>
								<div class="col-xs-8">
									<div class="checkbox">
										<label>
											<input name="map_settings[show_node_name]" type="hidden" value="0">
											<input name="map_settings[show_node_name]" type="checkbox" value="1" 
												   {if $map_settings.show_node_name == 1}checked{/if}
												   >Отображать обозначения объектов
										</label>
									</div>
								</div>
							</div>							

							<div class="form-group">
								<label class="col-xs-3 control-label"></label>
								<div class="col-xs-8">
									<div class="checkbox">
										<label>
											<input name="map_settings[get_connection_info]" type="hidden" value="0">
											<input name="map_settings[get_connection_info]" type="checkbox" value="1" 
												   {if $map_settings.get_connection_info == 1}checked{/if}
												   >Отображать дополнительную информацию (уровни сигналов)
										</label>
									</div>
								</div>
							</div>							
							
							
						</div>
					</div>
					
					
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
