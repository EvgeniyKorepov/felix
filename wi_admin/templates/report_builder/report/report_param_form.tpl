<div class="window" ctl="report_param_form">
	<div class="modal-dialog modal-md3">
		<div class="modal-content">
			<form name="fm_report_param">
				<input name="report_id" type="hidden" value="{$report_id}" />
				<input name="report_param_index" type="hidden" value="{$report_param_index}" />
				<input name="report_param_remove" type="hidden" value="0" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						Параметр отчета
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner-lrt">
						<div class="col-lg-6 col-md-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Тип параметра</label>
								<div class="col-xs-8">
									<select name="report_param[control_type]" class="form-control">
										<option value="input" {if $report_param.control_type == 'input'}selected{/if}>Поле ввода</option>
										<option value="date" {if $report_param.control_type == 'date'}selected{/if}>Выбор даты</option>
										<option value="select" {if $report_param.control_type == 'select'}selected{/if}>Выпадающий список</option>
										<option value="multiselect" {if $report_param.control_type == 'multiselect'}selected{/if}>Выпадающий список (мульти)</option>
									</select>
								</div>
							</div>
						</div>
						<div class="col-lg-6 col-md-12">
							<div class="form-group">
								<label class="col-xs-4 control-label">Размещение</label>
								<div class="col-xs-8">
									<select name="report_param[column]" class="form-control">
										<option value="A1" {if $report_param.column == 'A1'}selected{/if}>1й основной столбец</option>
										<option value="A2" {if $report_param.column == 'A2'}selected{/if}>2й основной столбец</option>
										<option value="B1" {if $report_param.column == 'B1'}selected{/if}>1й дополнительный столбец</option>
										<option value="B2" {if $report_param.column == 'B2'}selected{/if}>2й дополнительный столбец</option>
									</select>
								</div>
							</div>
						</div>
					</div>		
					
					<div name="report_param_fields">
						{include file="report_builder/report/report_param_fields.tpl"}
					</div>

				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный параметр отчета ?" class="btn btn-link btn-delete" value="Удалить" {if $report_param_index==''}disabled{/if} />
                            </div>
							<div class="pull-right panel-std-btn">
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								<input name="btn_save" type="button" class="btn btn-close" value="Записать" />
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
