<div id="{$win_id}" class="window" ctl="onu_edit_level_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">


<form name="fm_onu_edit_level_form" autocomplete="off">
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
				Редактирование базового уровня сигнала (Rx) для ONU<span style="margin-left:15px;">{*{$onu.onu_index.rack}/*}{if $onu.onu_index.slot >= 0}{$onu.onu_index.slot}&nbsp;/&nbsp;{/if}{$onu.onu_index.port}&nbsp;:&nbsp;{$onu.onu_index.onu_number}</span>
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="form-group">
						<label class="col-xs-5 control-label">Базовый уровень сигнала (Rx)</label>
						<div class="col-xs-5">
							<div class="input-group">
								<input name="onu[basic_signal_level]" type="text" class="form-control" value="{$onu.basic_signal_level|escape}" 
								validate="number"
								>
								<span class="input-group-addon" style="border-left:0">
									dBm
								</span>						  
							</div>
						</div>
					</div>
				</div>
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<input name="btn_copy_level" type="button" class="btn btn-close" value="Текущий уровень сигнала (Rx)" 
							signal_level="{$onu.signal_level}"/>
						</div>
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