{if !$rpc_client}{$rpc_client=[]}{/if}
<div class="window" ctl="rpc_client_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров RPC клиента
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-4 control-label">Перехватываемые вызовы</label>
								<div class="col-xs-8">
									<select name="rpc_client_mode" class="form-control">
                                    	<option value="module" mode="module" {if $rpc_client.module}selected{/if}>Все вызовы модуля</option>
                                        <option value="method" mode="method" {if $rpc_client.method}selected{/if}>Заданный метод</option>
                                    </select>
								</div>
							</div>
                            {if $rpc_client.method}{$disabled= 1}{else}{$disabled= 0}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Имя модуля</label>
								<div class="col-xs-8">
									<input name="rpc_client[module]" type="text" class="form-control" value="{$rpc_client.module}"
                                    mode="module"
                                    validate="non-empty"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Имя удаленного модуля</label>
								<div class="col-xs-8">
									<input name="rpc_client[remote_module]" type="text" class="form-control" value="{$rpc_client.remote_module}"
                                    mode="module"
                                    placeholder="такое же"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
                            {if !$rpc_client.method}{$disabled= 1}{else}{$disabled= 0}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Имя метода</label>
								<div class="col-xs-8">
									<input name="rpc_client[method]" type="text" class="form-control" value="{$rpc_client.method}"
                                    mode="method"
                                    validate="non-empty"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Имя удаленного метода</label>
								<div class="col-xs-8">
									<input name="rpc_client[remote_method]" type="text" class="form-control" value="{$rpc_client.remote_method}"
                                    mode="method"
                                    placeholder="такое же"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>


							<div class="form-group">
								<label class="col-xs-4 control-label">IP-адрес удаленного хоста</label>
								<div class="col-xs-4">
									<input name="rpc_client[host]" type="text" class="form-control"
                                    value="{$rpc_client.host}"
                                    placeholder="127.0.0.1"
									validate="ip-address"
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="rpc_client[port]" type="text" class="form-control"
                                    value="{$rpc_client.port}"
									placeholder="1113"
                                    validate="min:1,max:65535"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол</label>
								<div class="col-xs-8">
									<select name="rpc_client[protocol]" class="form-control">
                                    	<option value="http" {if $rpc_client.protocol == 'http'}selected{/if}>HTTP</option>
                                        <option value="https" {if $rpc_client.protocol == 'https'}selected{/if}>HTTPS</option>
                                    </select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Формат данных</label>
								<div class="col-xs-8">
									<select name="rpc_client[format]" class="form-control">
                                    	<option value="json" {if $rpc_client.format == 'json'}selected{/if}>JSON</option>
                                        <option value="xml" {if $rpc_client.format == 'xml'}selected{/if}>XML</option>
                                    </select>
								</div>
							</div>
						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данного RPC клиента ?" class="btn btn-link btn-delete" value="Удалить" />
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
