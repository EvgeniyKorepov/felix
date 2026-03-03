<div id="{$win_id}" class="window" ctl="onu_edit_config_form">
	<div class="modal-dialog modal-md" style="width:44vw;">
		<div class="modal-content">


<form name="fm_onu_edit_config_form">
	<input name="onu[pon_device_id]" type="hidden" value="{$onu.pon_device_id}" />


			<div class="modal-header">
				<button name="btn_close" type="button" class="close"><span>&times;</span></button>
				<h4 class="modal-title">
				Редактирование конфигурации абонентского терминала
				</h4>
			</div>

			<div class="modal-body">
				<div class="row form-inner-lrb">
					<div class="col-md-12 col-sm-12">
					
						<div class="form-group">
							<label class="control-label">Текущая конфигурация ONU</label>
							<textarea name="onu[config]" class="form-control" rows="15"></textarea>
						</div>

						<div class="form-group">
							<label class="control-label">Заменить на новую конфигурацию по шаблону</label>
							<select name="onu[config_tmpl]" class="form-control">
								<option value="0"></option>
									{foreach $config_tmpl as $ct}
										<option value="{$ct.id}" >{$ct.name}{if $ct.comment} / {$ct.comment}{/if}</option>
									{/foreach}
							</select>
						</div>

					</div>
				</div>
				<div name="spinner" style="display:none;padding-top: 250px;"><i class="fa fa-refresh fa-spin fa-3x fa-fw"></i></div>
			</div>	<!-- /modal-body -->
				
			<div class="modal-footer">
				<div class="row">
					<div class="col-xs-12">
						<div class="pull-left panel-std-btn">
							<a name="btn_delete" class="btn btn-link btn-delete"  style="margin-left:0"
								confirm="Вы действительно хотите удалить конфигурацию данного абонентского терминала ?" >
							<i class="fa fa-remove"></i>Удалить 
							</a>
						</div>
						<div class="pull-right panel-std-btn">
							<a name="refresh" class="btn btn-link" style="margin-right:30px"><i class="fa fa-refresh fa-green"></i>Обновить</a>
							<input name="btn_ok" type="button" class="btn btn-primary btn-ok" disabled value="Применить" />
							<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
						</div>
					</div>
				</div>
			</div>	<!-- /modal-footer -->

</form>

		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>