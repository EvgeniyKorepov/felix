<div id="{$win_id}" class="window" ctl="alert_edit_info_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_alert_edit_info_form" autocomplete="off">
	<input name="alert[id]" type="hidden" value="{$alert.id}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Редактирование комментария к аварии
				</h4>
			</div>

			<div class="modal-body">
				<div class="row form-inner">
					<div class="form-group">
						<label class="col-xs-3 control-label">Комментарий</label>
						<div class="col-xs-9"><textarea name="alert[info]" rows="5" class="form-control">{$alert.info|escape}</textarea></div>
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