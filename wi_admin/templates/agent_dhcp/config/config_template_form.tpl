<div class="window" ctl="agent_dhcp_config_template_form">
	<div class="modal-dialog modal-lg">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="old_filename" type="hidden" value="{$filename}" />
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					{if $type == 'template'}
					Встроенный шаблон конфигурации DHCP сервера
					{else}
						{if $filename}
						Редактирование шаблона конфигурации DHCP сервера
						{else}
						Новый шаблон конфигурации DHCP сервера
						{/if}
					{/if}
					</h4>
				</div>
	
				<div class="modal-body">
	
					<div class="row form-inner"  style="padding-top: 15px;">
						
						<div class="row">
							<div class="col-xs-1" style="text-align: right;padding-top: 3px;">
								<label class="control-label">Имя файла</label>
							</div>
							<div class="col-xs-3">
								<input name="filename" type="text" class="form-control" value="{$filename}" validate="non-empty">
							</div>
							<div class="col-xs-offset-1 col-xs-1" style="text-align: right;padding-top: 3px;">
								<label class="control-label">Описание</label>
							</div>
							<div class="col-xs-6">
								<input name="info" type="text" class="form-control"	value="{$info}">
							</div>
						</div>
					</div>
				
					
					<div class="row form-inner-lr form-horizontal">
						<div class="col-sm-12">
							<div class="form-group">
								<textarea name="config_template" class="form-control">{$config_template}</textarea>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
								{if $type != 'template' && $filename != ''}
								<a name="btn_delete" class="btn-delete"
									confirm="Вы действительно хотите удалить данный шаблон конфигурации ?" 
								   	style="margin-right: 16px"
								>
								<i class="fa fa-remove"></i>Удалить 
								</a>								
								{/if}
								{if $filename != ''}
								<a name="btn_copy" type="button" 
								copy_suffix="(1)"
								class="btn btn-link"><i class="fa fa-copy" style="margin-right: 8px"></i>Добавить копию шаблона конфигурации</a>
								{/if}
                            </div>
							<div class="pull-right panel-std-btn">
								{if $type != 'template'}
								<input name="btn_ok" type="button" class="btn btn-primary btn-ok" value="ОК" />
								{/if}
								<input name="btn_close" type="button" class="btn btn-close" value="Закрыть" />
							</div>
						</div>
					</div>
				</div>	<!-- /modal-footer -->
	
			</form>
		</div>	<!-- /modal-content -->
	</div>	<!-- /modal-dialog -->
</div>
