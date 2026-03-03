<div id="{$win_id}" class="window" ctl="port_number_edit_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


	<form name="fm_port_number_edit_form" autocomplete="off">
		<input name="port[device_id]" type="hidden" value={$port.device_id}>

		<div class="modal-header">
			<button name="btn_close" type="button" class="close"><span>&times;</span></button>
			<h4 class="modal-title">
				Редактирование номера порта
			</h4>
		</div>

		<div class="modal-body form-horizontal">
			<div class="row">
				<div class="col-xs-12">
					<div class="form-group">
						<label class="col-xs-5 control-label">Номер(имя) порта</label>
						<div class="col-xs-4">
							<input name="port[number]" class="form-control" value="{$port.number|escape}"
							   validate="non-empty"
							>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-5 control-label">Идентификатор интерфейса (SNMP)</label>
						<div class="col-xs-4">
							<input name="port[if_index]" class="form-control" value="{$port.if_index}">
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-5 control-label">Имя интерфейса (SNMP)</label>
						<div class="col-xs-4">
							<select name="if_index" class="form-control"></select>
						</div>
					</div>
					{if $port.usage == '7'}
					<div class="form-group">
						<label class="col-xs-5 control-label">Порт PON</label>
						<div class="col-xs-7">
							<div class="form-inline">
							<input name="port[pon_rack]" class="form-control" value="{$port.pon_rack}" style="width:55px" placeholder="0"><span style="margin:0 5px 0 6px">/</span>
							<input name="port[pon_slot]" class="form-control" value="{$port.pon_slot}" style="width:55px" placeholder="0"><span style="margin:0 5px 0 6px">/</span>
							<input name="port[pon_port]" class="form-control" value="{$port.pon_port}" style="width:55px" placeholder="0">
							</div>
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-5 control-label">ONU C-VLAN</label>
						<div class="col-xs-4">
							<div class="input-group">
								<span class="input-group-addon">Номер ONU + </span>
								<input name="port[pon_onu_vlan]" class="form-control" value="{$port.pon_onu_vlan}" placeholder="1">
							</div>
						</div>
					</div>
					{else}
					<input name="port[pon_rack]" type="hidden" value="">
					<input name="port[pon_slot]" type="hidden" value="">
					<input name="port[pon_port]" type="hidden" value="">
					<input name="port[pon_onu_vlan]" type="hidden" value="">
					{/if}
				</div>
			</div>
		</div>	<!-- /modal-body -->

		<div class="modal-footer">
			<div class="row">
				<div class="col-xs-12">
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