<div id="{$win_id}" class="window" ctl="device_address_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_device_address_form" autocomplete="off">
			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
					Адрес установки оборудования
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-5 control-label">Город</label>
							<div class="col-xs-7">
								<select address="city" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label">Улица</label>
							<div class="col-xs-7">
								<select address="street" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label"><a name="search_address" class="btn-link" style="margin-right:8px;"><i class="fa fa-search"></i></a>Дом</label>
							<div class="col-xs-7">
								<select address="building" class="form-control addresspicker">
									<option value="0"></option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-5 control-label" style="padding-left:0;"><nobr>
								<a name="add_mountpoint"><i class="fa fa-plus fa-green"></i></a>Точка монтажа оборудования</nobr></label>
							<div class="col-xs-7">
								<input type="hidden" name="device[address_id]" value="{$device.address_id}"/>
								<select name="device[address_id]" address="address" class="form-control addresspicker">
									<option value="0"></option>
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