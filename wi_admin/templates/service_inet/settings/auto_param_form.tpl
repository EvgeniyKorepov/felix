{if !$auto_param}{$auto_param=[]}{/if}
<div class="window" ctl="service_inet_auto_param_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_service_inet_auto_param_form">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $auto_param}
						Редактирование параметра подключения
						{else}
						Добавление параметра подключения
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-3 control-label">Параметр подключения</label>
								<div class="col-xs-9">
									<div class="input-group">
										<span class="input-group-addon" style="">
											$
										</span>
										<input name="auto_param[name]" class="form-control" value="{$auto_param.name|escape}" validate="non-empty">
									</div>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-3 control-label">Выражение</label>
								<div class="col-xs-9">
									<textarea style="height: 200px" name="auto_param[value]" class="form-control">{$auto_param.value|escape}</textarea>
								</div>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $auto_param}
							<div class="pull-left panel-std-btn">
								<input name="btn_delete" type="button" 
								confirm="Вы действительно хотите удалить данный параметр POST из списка ?" 
								class="btn btn-link btn-delete" value="Удалить" />
							</div>
							{/if}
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
