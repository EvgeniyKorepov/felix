<div class="window" ctl="report_column_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_report_column">
				<input name="report_id" type="hidden" value="{$report_id}" />
				<input name="report_column_index" type="hidden" value="{$report_column_index}" />
				<input name="report_column_remove" type="hidden" value="0" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						Столбец данных отчета
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">
						<div class="col-lg-10 col-md-12">
							<div class="form-group">
								<label class="col-xs-5 control-label">Имя столбца в SQL запросе</label>
								<div class="col-xs-7">
									<input name="report_column[name]" type="text" class="form-control"
									value="{$report_column.name|escape}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Заголовок в отчете</label>
								<div class="col-xs-7">
									<input name="report_column[label]" type="text" class="form-control"
									value="{$report_column.label|escape}"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Отображение в отчете</label>
								<div class="col-xs-7">
									<select name="report_column[visible]" class="form-control">
										<option value="1" {if $report_column.visible == '1'}selected{/if}>Отображать</option>
										<option value="0" {if $report_column.visible == '0'}selected{/if}>Не отображать</option>
									</select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-5 control-label">Вычисляемое поле</label>
								<div class="col-xs-7">
									<select name="report_column[calc]" class="form-control">
										<option value="">Не отображать</option>
										<option value="sum" {if $report_column.calc == 'sum'}selected{/if}>Сумма значений в столбце</option>
									</select>
								</div>
							</div>
						</div>
					</div>		
					
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный столбец данных отчета ?" class="btn btn-link btn-delete" value="Удалить" {if $report_column_index==''}disabled{/if} />
                            </div>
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
