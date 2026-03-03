{if !$url_param}{$url_param=[]}{/if}
<div class="window" ctl="notifier_url_param_form">
	<div class="modal-dialog modal-sm">
		<div class="modal-content">
			<form name="fm_notifier_url_param_form">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
						{if $url_param}
						Редактирование переменной
						{else}
						Добавление переменной
						{/if}
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">

					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-2 control-label">Название</label>
								<div class="col-xs-10">
									<div class="input-group">
										<span class="input-group-addon" style="">
											$
										</span>
										<input name="url_param[name]" class="form-control" value="{$url_param.name|escape}" validate="non-empty">
									</div>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-2 control-label">Значение</label>
								<div class="col-xs-10">
									<input name="url_param[value]" class="form-control" value="{$url_param.value|escape}"
									placeholder="{$url_param.default|escape}"	   
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-2 control-label">Комментарий</label>
								<div class="col-xs-10">
									<input name="url_param[comment]" class="form-control" value="{$url_param.comment|escape}">
								</div>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
							{if $url_param}
							<div class="pull-left panel-std-btn">
								<input name="btn_delete" type="button" 
								confirm="Вы действительно хотите удалить данную переменную ?" 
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
