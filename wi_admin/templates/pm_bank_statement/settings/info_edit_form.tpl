<div class="window" ctl="pm_bank_statement_info_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_edit_param">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $position != ''}
				Редактирование дополнительной информации
				{else}
				Новая дополнительная информация
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-5 control-label">Номер столбца</label>
							<div class="col-xs-3">
								<input class="form-control" name="column" value="{$info.column}">
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Отображаемое название столбца</label>
							<div class="col-xs-7">
								<input class="form-control" name="label" value="{$info.label}" >
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Имя параметра для сохранения</label>
							<div class="col-xs-7">
								<input class="form-control" name="name" value="{$info.name}" placeholder="не сохранять"
									   validate="alphanumeric"
									   >
							</div>
						</div>

					</div>

				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данную доп. информацию ?" class="btn btn-link btn-delete" value="Удалить">
						</div>
						<div class="pull-right panel-std-btn">
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="OK" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
