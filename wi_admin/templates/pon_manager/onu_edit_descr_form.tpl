<div id="{$win_id}" class="window" ctl="onu_edit_descr_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_onu_edit_descr_form" autocomplete="off">
	<input name="onu[pon_device_id]" type="hidden" value="{$onu.pon_device_id}" />
	<input name="onu[onu_index][rack]" type="hidden" value="{$onu.onu_index.rack}" />
	<input name="onu[onu_index][slot]" type="hidden" value="{$onu.onu_index.slot}" />
	{if $pon_device_model_id == 111 || $pon_device_model_id == 112 
	} {*ELTEX LTE*}
	<input name="onu[onu_index][port]" type="hidden" value="-1" />
	{else}
	<input name="onu[onu_index][port]" type="hidden" value="{$onu.onu_index.port}" />
	{/if}
	<input name="onu[onu_index][onu_number]" type="hidden" value="{$onu.onu_index.onu_number}" />

			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Описание ONU <span style="margin-left:15px;">{*{$onu.onu_index.rack}/*}{if $onu.onu_index.slot >= 0}{$onu.onu_index.slot}&nbsp;/&nbsp;{/if}{$onu.onu_index.port}&nbsp;:&nbsp;{$onu.onu_index.onu_number}</span>
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="form-group">
						<label class="col-xs-3 control-label">Описание</label>
						<div class="col-xs-9">
							<input name="onu[descr]" type="text" class="form-control" value="{$onu.descr|escape}" >
						</div>
					</div>
					{if $pon_device_model_id == 101 || $pon_device_model_id == 102 || $pon_device_model_id == 103 ||
						$pon_device_model_id == 111 || $pon_device_model_id == 112 || $pon_device_model_id == 411
					} {*ELTEX LTE/LTP*}
					<input name="onu[old_description]" type="hidden" value="{$onu.description|escape}" />
					<div class="form-group">
						<label class="col-xs-3 control-label">Доп. описание *</label>
						<div class="col-xs-9">
							<input name="onu[description]" type="text" class="form-control" value="{$onu.description|escape}" >
						</div>
					</div>
					<div class="form-group">
						<label class="col-xs-3 control-label"></label>
						<div class="col-xs-9">
							* Данные сохраняются на PON оборудовании
						</div>
					</div>
					{/if}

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