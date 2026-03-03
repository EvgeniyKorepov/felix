<div id="{$win_id}" class="window transparent" ctl="service_smotreshka_agent_report_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_agent_report_form">
			
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Отчет агента (услуга &laquo;Смотрёшка&raquo;)
				</h4>
			</div>

			<div class="modal-body form-horizontal form-inner-tb">
				<div class="row">
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">Отчетный период</label>
							<div class="col-xs-4">
								<input name="period_month" type="text" class="form-control" >
							</div>
						</div>
					</div>
					<div class="col-sm-12">
						<div style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0; margin:0 15px 30px 15px">Документы</div>
					</div>
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-2 control-label"></label>
							<div class="col-xs-8"><a class="btn btn-link" name="download_document" document_template_id="1"><i class="fa fa-download" style="margin-right: 8px;"></i>Отчет агента</a></div>
						</div>
					</div>
					<div class="col-sm-12">
						<div class="form-group">
							<label class="col-xs-2 control-label"></label>
							<div class="col-xs-8"><a class="btn btn-link" name="download_document" document_template_id="2"><i class="fa fa-download" style="margin-right: 8px;"></i>Акт сдачи-приема работ (услуг)</a></div>
						</div>
					</div>
				</div>
			</div>	<!-- /modal-body -->


			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
