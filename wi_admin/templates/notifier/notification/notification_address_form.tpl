<div class="window" ctl="notification_address_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
		<form name="fm_notification_address">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">Добавление адреса для оповещения
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner-lrb">
					<div class="col-md-12 col-sm-12">
						<div class="form-section-name2">Адрес подключения</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Город</label>
							<div class="col-xs-9">
								<select name="address[city_id]" address="city" class="form-control addresspicker">
									<option value="0">любой</option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Улица</label>
							<div class="col-xs-9">
								<select name="address[street_id]" address="street" class="form-control addresspicker">
									<option value="0">любая</option>
								</select>
							</div>
						</div>
						<div class="form-group">
							<label class="col-xs-3 control-label">Дом</label>
							<div class="col-xs-9">
								<select name="address[building_id]" address="building" class="form-control addresspicker">
									<option value="0">любой</option>
								</select>
							</div>
						</div>
					</div>
				</div>
			</div>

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
