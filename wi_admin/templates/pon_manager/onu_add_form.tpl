<div id="{$win_id}" class="window" ctl="onu_add_form">
	<div class="modal-dialog modal-md">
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

<form name="fm_onu_add_form">
	<input name="onu[pon_device_id]" type="hidden" value="{$onu.pon_device_id}" />
	<input name="pon_device_model_id" type="hidden" value="{$pon_device_model_id}" />


			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Добавление конфигурации нового абонентского терминала (ONU)
				</h4>
			</div>

			<div class="modal-body form-horizontal">
				<div class="row form-inner-rtb">
					<div class="col-md-12 col-sm-12">
					
						<div class="form-group">
							<label class="col-xs-4 control-label">Способ добавления</label>
							<div class="col-xs-8">
								<select name="onu[add_method]" class="form-control">
									<option value="1">Выбрать ONU из списка доступных</option>
									<option value="2">Задать параметры вручную</option>
								</select>
							</div>
						</div>

						<div class="form-group" add_method="1">
							<label class="col-xs-4 control-label">Доступные ONU</label>
							<div class="col-xs-8">
								<table class="table table-bordered table-frame table-hover" name="uncfg_onu">
									<thead>
									<tr>
										<td style="width:10px"></td>
										<td style="width:100px">Слот&nbsp;/&nbsp;Порт</td>
										{if $tech == 'epon'}
										<td style="width:140px">MAC</td>
										<td style="width:140px">Тип</td>
										{else if $tech == 'gpon'}
										<td style="width:140px">Серийный номер</td>
										{/if}
									</tr>
									</thead>
									<tbody>
									</tbody>
								</table>
							</div>
						</div>

						<div class="form-group" add_method="2" style="display:none">
							<input name="onu[rack]" type="hidden" value="1">
							<label class="col-xs-4 control-label">Слот / Порт</label>
							<div class="col-xs-8">
								<div class="input-group">
									<span class="input-group-btn" style="width:auto">
									<select name="onu[slot]" class="form-control"
									{if $pon_device_model_id == 111 || $pon_device_model_id == 112 || 
									$pon_device_model_id == 101 || $pon_device_model_id == 102 || $pon_device_model_id == 103}
									disabled
									{/if}
									>
										<option value="">любой</option>
										{for $i= 0 to 16}
										<option value="{$i}">{$i}</option>
										{/for}
									</select>
									</span>
									<span class="input-group-addon" style="font-size: 2rem; padding: 0 5px; border:none; background-color:transparent;">/</span>
									<span class="input-group-btn" style="width:auto">
									<select name="onu[port]" class="form-control"
									{if $pon_device_model_id == 111 || $pon_device_model_id == 112}
									disabled
									{/if}
									>
										<option value="">любой</option>
										{for $i= 0 to 32}
										<option value="{$i}">{$i}</option>
										{/for}
									</select>
									</span>
								</div>
							</div>
						</div>

						<div class="form-group" add_method="2" style="display:none">
							{if $tech == 'epon'}
								<label class="col-xs-4 control-label">MAC</label>
								<div class="col-xs-8">
									<input name="onu[mac]" type="text" class="form-control" />
								</div>
							{else if $tech == 'gpon'}
								<label class="col-xs-4 control-label">Серийный номер</label>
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
				<div name="spinner" style="display:none;padding-top: 100px;"><i class="fa fa-refresh fa-spin fa-3x fa-fw"></i></div>
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-right panel-std-btn">
							<a add_method="1" name="refresh" class="btn btn-link" style="margin-right:30px"><i class="fa fa-refresh fa-green"></i>Обновить</a>
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" disabled value="Добавить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

</form>

		</div>	<!-- /modal-content -->
		
	</div>	<!-- /modal-dialog -->
</div>