<div id="{$win_id}" class="window" ctl="port_config_add_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


	<form name="fm_port_config_add_form" autocomplete="off">
		<input name="port_config_add[device_id]" type="hidden" value={$device_id}>

		<div class="modal-header">
			<button name="btn_close" type="button" class="close"><span>&times;</span></button>
			<h4 class="modal-title">
				Добавление портов вручную
			</h4>
		</div>

		<div class="modal-body form-horizontal">
			<div class="row">
				<div class="col-xs-12">
					<div class="form-group">
						<label class="col-xs-5 control-label">Число портов</label>
						<div class="col-xs-2">
							<input name="port_config_add[port_count]" class="form-control"
							   validate="non-empty,positive,integer"
							>
						</div>
					</div>
				</div>
				<div class="col-xs-12">
					<div class="form-group">
						<label class="col-xs-5 control-label">Назначение портов</label>
						<div class="col-xs-6">
							<select name="port_config_add[port_usage]" class="form-control">
								{foreach $port_usage as $id => $u}
									<option value="{$id}">{$u.name|escape}</option>
								{/foreach}
							</select>
						</div>
					</div>
				</div>
			</div>
		</div>	<!-- /modal-body -->

		<div class="modal-footer">
			<div class="row">
				<div class="col-xs-12">
					<div class="pull-right panel-std-btn">
						<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="Добавить" />
						<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
					</div>
				</div>
			</div>
		</div>	<!-- /modal-footer -->

	</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>