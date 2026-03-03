<div class="window" ctl="agent_radius_template_select_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
				<input name="service" type="hidden" value="{$service}" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $service == 'service_dhcp'}
					Выбор шаблона DHCP сервера
					{else}
					Выбор шаблона NAS
					{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							
							<div class="form-group">
								<label class="col-xs-2 control-label">Тип {if $service == 'service_dhcp'}DHCP{else}NAS{/if}</label>
								<div class="col-xs-10">
									<select class="form-control" name="nas_type_id">
										<option></option>
										{if $nas_type}
										{foreach $nas_type as $id => $t}
											{if ($service == 'service_inet' && $t.service == 'service_inet') ||
												($service == 'service_phone' && $t.service == 'service_phone') ||
												($service == 'service_dhcp' && $t.service == 'service_dhcp')
											}
												<option value="{$id}" 
													{if $id == $nas_type_id}selected{/if}
														>{$t.name}</option>
											{/if}
										{/foreach}
										{/if}
									</select>
								</div>
							</div>
							

							<div class="form-group">
								<label class="col-xs-2 control-label">Шаблон</label>
								<div class="col-xs-10">
									<select class="form-control" name="nas_template">
										<option></option>
										{if $nas_template}
										{foreach $nas_template as $id => $t}
											<option value="{$id}"
													description="{$t.info.description}"
													scheme_link="{$t.info.scheme_link}"
											>{$t.info.name}</option>
										{/foreach}
										{/if}
									</select>
								</div>
							</div>

							<div class="form-group" style="display: none;padding-top:15px">
								<label class="col-xs-2 control-label"></label>
								<div class="col-xs-10" style="padding-left: 42px;">
									<i class="fa fa-info-circle" style="font-size:18px;color: #96c5de;left: 16px;position: absolute;"></i>
									<span name="description"></span>
								</div>
							</div>
							<div class="form-group" style="display: none;padding-top:15px">
								<label class="col-xs-2 control-label"></label>
								<div class="col-xs-10" style="padding-left: 42px;">
									<i class="fa fa-external-link" style="font-size:18px;color: #96c5de;left: 16px;position: absolute;"></i>
									Пример схемы включения:<br><a name="scheme_link" target="_blank" href=""></a>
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
