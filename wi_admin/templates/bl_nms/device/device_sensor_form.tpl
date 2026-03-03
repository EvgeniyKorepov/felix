<div class="window" ctl="device_sensor_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						Добавление сенсора к оборудованию
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-2 control-label">Сенсор</label>
								<div class="col-xs-10">
									<select class="form-control" name="sensor">
									{foreach $sensor_type as $st_id => $st_name}
										{$ok=0}
										{foreach $sensor as $s}{if $sensor_list[$s.id]}{continue}{/if}{if $st_id == $s.sensor_type}{$ok=1}{break}{/if}{/foreach}
										{if $ok}
										<optgroup label="{$st_name}">
										{foreach $sensor as $s}
											{if $sensor_list[$s.id]}{continue}{/if}
											{if $st_id == $s.sensor_type}
												<option value="{$s.id}" 
													sensor_type="{$st_name|escape}" 
													alert_name="{$s.alert_name|escape}"
													alert_state="{$sensor_state[$s.alert_state]|escape}"
												>{$s.name}</option>
											{/if}
										{/foreach}
										</optgroup>
										{/if}
									{/foreach}
									</select>
								</div>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" disabled />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
