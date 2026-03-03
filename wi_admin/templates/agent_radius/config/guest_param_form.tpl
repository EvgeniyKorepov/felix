{if !$guest_param}{$guest_param=[]}{/if}
<div class="window" ctl="agent_radius_guest_param_form">
	<div class="modal-dialog modal-md2">
		<div class="modal-content">
			<form name="fm_agent_radius_guest_param_form">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $guest_param}
						Редактирование сохраняемого параметра
						{else}
						Добавление сохраняемого параметра
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-3 control-label">Имя параметра</label>
								<div class="col-xs-9">
									<div class="input-group">
										<span class="input-group-addon" style="">
											$
										</span>
										<input name="guest_param[name]" class="form-control" value="{$guest_param.name|escape}" validate="non-empty">
									</div>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-3 control-label">Значение</label>
								<div class="col-xs-9">
									<textarea style="height: 100px" name="guest_param[value]" class="form-control">{$guest_param.value|escape}</textarea>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-3 control-label">Комментарий</label>
								<div class="col-xs-9">
									<input name="guest_param[comment]" type="text" class="form-control"
                                    value="{$guest_param.comment|escape}"
									>
								</div>
							</div>

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $guest_param}
							<div class="pull-left panel-std-btn">
								<input name="btn_delete" type="button" 
								confirm="Вы действительно хотите удалить данный параметр из списка ?" 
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
