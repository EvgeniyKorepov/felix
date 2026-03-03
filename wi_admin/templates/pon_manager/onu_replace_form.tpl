<div id="{$win_id}" class="window" ctl="onu_replace_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">

{if $pon_device_model_id == 111 ||
	$pon_device_model_id == 112 ||
	$pon_device_model_id == 411 ||
	$pon_device_model_id == 511
}
	{$tech='epon'}
{else}
	{$tech='gpon'}
{/if}


<form name="fm_onu_replace_form">
	<input name="onu[pon_device_id]" type="hidden" value="{$onu.pon_device_id}" />


			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Замена абонентского терминала
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner">
					<div class="col-md-12 col-sm-12">
						<div class="form-group">
							{if $tech == 'epon'}
								<label class="col-xs-4 control-label">MAC адрес (новый)</label>
								<div class="col-xs-8">
									<input name="onu[mac]" type="text" class="form-control" />
								</div>
							{else}
								<label class="col-xs-4 control-label">Серийный номер (новый)</label>
								<div class="col-xs-8">
									<input name="onu[serial_number]" type="text" class="form-control" />
								</div>
							{/if}
						</div>
						<div class="form-group">
							<label class="col-xs-4 control-label">Шаблон конфигурации ONU</label>
							<div class="col-xs-8">
								<select name="onu[config_tmpl]" class="form-control">
									<option value="0"></option>
									{foreach $config_tmpl as $ct}
										<option value="{$ct.id}" {if $ct.f_default}selected{/if} >{$ct.name}{if $ct.comment} / {$ct.comment}{/if}</option>
									{/foreach}
								</select>
							</div>
						</div>
					</div>
				</div>
				<div name="spinner" style="display:none;padding-top: 60px;"><i class="fa fa-refresh fa-spin fa-3x fa-fw"></i></div>
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<a name="refresh" class="btn btn-link" style="margin-right:30px"><i class="fa fa-refresh fa-green"></i>Обновить</a>
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" disabled value="Заменить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>