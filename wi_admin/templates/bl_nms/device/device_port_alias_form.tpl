<div id="{$win_id}" class="window" ctl="device_port_alias_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_device_port_alias_form" autocomplete="off">
			<input name="device_port[device_id]" value="{$device_id}" type="hidden">
			<input name="device_port[if_index]" value="{$if_index}" type="hidden">

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
					Редактирование описания порта оборудования
				</h4>
			</div>

			<div class="modal-body form-horizontal form-inner-lrt2">
				<div class="row form-inner">
					<div class="form-group">
						<label class="col-xs-3 control-label">Описание</label>
						<div class="col-xs-9">
							<input name="device_port[if_alias]" class="form-control" value="{$if_alias|escape}">
						</div>
					</div>
					
					<div class="form-group" style="padding-top: 15px;">
						<label class="col-xs-3 control-label"></label>
						<div class="col-xs-9" style="padding-left: 42px;">
							<i class="fa fa-info-circle" style="font-size:18px;color: #96c5de;left: 16px;position: absolute;"></i>
							<span name="description">Данные сохраняются на оборудовании</span>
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