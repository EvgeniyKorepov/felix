<div class="window" ctl="customer_document_file_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_customer_document_file">
				<input name="customer_document_file[id]" type="hidden" value="{$customer_document_file.id}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование описания файла
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
					<div class="form-group">
						<label class="col-xs-4 control-label">Название</label>
						<div class="col-xs-8">
							<input name="customer_document_file[name]" type="text" class="form-control" value="{$customer_document_file.name}"
								   placeholder="{$customer_document_file.filename}"
								   >
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-4 control-label">Комментарий</label>
						<div class="col-xs-8">
							<textarea class="form-control" name="customer_document_file[comment]">{$customer_document_file.comment|escape}</textarea>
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
