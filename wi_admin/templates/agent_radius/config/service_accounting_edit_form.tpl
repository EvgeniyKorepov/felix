<div class="window" ctl="agent_radius_service_accounting_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						Дополнительные условия учета трафика
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row">		
						<div class="col-sm-12">

                            <div class="form-group">
                                <input name="service_accounting[accounting_by_service]" type="hidden" value="0">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="service_accounting[accounting_by_service]" type="checkbox" value="1"
                                    {if $service_accounting.accounting_by_service}checked{/if}
                                    >Требуются дополнительные условия выбора пакетов RADIUS для учета трафика
                                </label>
                                </div>
                            </div>
							<div accounting_by_service="1" {if !$service_accounting.accounting_by_service}style="display:none"{/if}>
								<div class="form-section-name2">
								RADIUS-Accounting пакет должен содержать
								</div>
								<div class="form-group">
									<label class="col-xs-6 control-label">Имя RADIUS-атрибута</label>
									<div class="col-xs-6">
										<input name="service_accounting[service_accounting_attribute]" type="text" class="form-control"
										value="{$service_accounting.service_accounting_attribute}"
										>
									</div>
								</div>
								<div class="form-group">
									<label class="col-xs-6 control-label">Значение RADIUS-атрибута должно содержать</label>
									<div class="col-xs-6">
										<input name="service_accounting[service_accounting_attribute_substr]" type="text" class="form-control"
										value="{$service_accounting.service_accounting_attribute_substr}"
										>
									</div>
								</div>
								<div class="form-section-name2">
								RADIUS-Accounting пакет НЕ должен содержать
								</div>
								<div class="form-group">
									<label class="col-xs-6 control-label">Имя RADIUS-атрибута</label>
									<div class="col-xs-6">
										<input name="service_accounting[service_accounting_no_attribute]" type="text" class="form-control"
										value="{$service_accounting.service_accounting_no_attribute}"
										>
									</div>
								</div>
							</div>
						</div>
					</div>
					
					<div class="row">		
						<div class="col-sm-12">

                            <div class="form-group">
                                <input name="service_accounting[session_on_access_accept]" type="hidden" value="0">
                                <label class="col-xs-2 control-label"></label>
                                <div class="checkbox col-xs-10">
                                <label>                    	
                                    <input name="service_accounting[session_on_access_accept]" type="checkbox" value="1"
                                    {if $service_accounting.session_on_access_accept}checked{/if}
                                    >Создавать RADIUS сессию в базе данных при отправке Access-Accept пакета <br><i class="comment">(для режима работы "без Accounting пакетов")</i>
                                </label>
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
