<div class="window" ctl="cat_connection_param_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_edit_param">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				{if $position != ''}
				Редактирование параметра подключения к оборудованию
				{else}
				Новый параметр подключения к оборудования
				{/if}
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-4 control-label">ID</label>
							<div class="col-xs-3">
								<input class="form-control" name="id" value="{$param.id}">
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Название параметра</label>
							<div class="col-xs-7">
								<input class="form-control" name="label" value="{$param.label}" >
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Проверка формата данных</label>
							<div class="col-xs-7">
								<input class="form-control" name="validate" value="{$param.validate}" >
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Заполнитель</label>
							<div class="col-xs-7">
								<input class="form-control" name="placeholder" value="{$param.placeholder|escape}" >
							</div>
						</div>

					</div>

				</div>
			</div>

			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный параметр подключения к оборудованию ?" class="btn btn-link btn-delete" value="Удалить">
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
