<div id="{$win_id}" class="window" ctl="config_save_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Сохранение копии текущей конфигурации
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row">
					<form name="fm_config">
						<input name="type" value="save" type="hidden">
						<input name="direction" value="to" type="hidden">
						<div class="col-sm-12">
							<div class="form-group">
								<label class="col-xs-3 control-label">Имя копии</label>
								<div class="col-xs-7">
									<input name="name" type="text" class="form-control" value="{$smarty.now|date_format:'%Y-%m-%d_%H-%M'}">
								</div>
							</div>
						</div>
					</form>
				</div>
			</div>	<!-- /modal-body -->
		
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<input name="btn_save" type="button" class="btn btn-ok" value="Сохранить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
