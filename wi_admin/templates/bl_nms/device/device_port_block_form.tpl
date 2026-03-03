<div id="{$win_id}" class="window" ctl="device_port_block_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_device_port_block_form" autocomplete="off">
			<input name="device_port[device_id]" value="{$device_id}" type="hidden">
			<input name="device_port[if_index]" value="{$if_index}" type="hidden">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
					Блокировка порта
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="form-group">
						<label class="col-xs-3 control-label">Действие</label>
						<div class="col-xs-9">
							<select name="device_port[admin_status]" class="form-control">
								<option></option>
								<option value="2">Административная блокировка</option>
								<option value="1">Снять административную блокировку</option>
							</select>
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