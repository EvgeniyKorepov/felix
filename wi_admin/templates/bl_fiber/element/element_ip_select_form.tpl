<div class="window" ctl="element_ip_select_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
		<form name="fm_ip_select">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Выбор IP-адреса оборудования
				</h4>
			</div>

			<div class="modal-body form-horizontal">				
				<div class="row form-inner-lrb">
					<div class="col-xs-12">
						<div class="form-group">
							<label class="col-xs-3 control-label">Адрес установки</label>
							<div class="col-xs-9">
								 <input class="form-control" value="{$address_name|escape}" readonly>
							</div>
						</div>
					</div>
					<div class="col-xs-12">
						<table class="table table-frame table-narrow" style="margin-bottom:0;">
							<thead>
								<tr>
									<td>IP-адрес</td>
									<td>Модель оборудования</td>
									<td>Название</td>
									<td>Комментарий</td>
									<td>Статус</td>
								</tr>
							</thead>
							<tbody>
							{foreach $device as $d}
							<tr>
								<td><a device_ip="{$d.ip}" device_state="{$d.state}">{$d.ip}</a></td>
								<td>{$d.sys_descr}</td>
								<td>{$d.name}</td>
								<td>{$d.comment}</td>
								<td><nobr><i class="fa fa-circle fa-device-state" state="{$d.state}"></i>{$sensor_state[$d.state]}</nobr></td>
							</tr>
							{/foreach}
							</tbody>
						</table>
					</div>

				</div>
			</div>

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
