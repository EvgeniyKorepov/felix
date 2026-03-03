{if !$rpc_server}{$rpc_server=[]}{/if}
<div class="window" ctl="rpc_server_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров RPC сервера
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
                            	{assign var="listen" value=":"|explode:$rpc_server.listen}
								<label class="col-xs-4 control-label">IP-адрес</label>
								<div class="col-xs-4">
									<input name="rpc_server_ip" type="text" class="form-control" value="{if $listen[0]}{$listen[0]}{else}127.0.0.1{/if}"
									validate="non-empty,ip-address"
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="rpc_server_port" type="text" class="form-control" value="{$listen[1]}"
									placeholder="1113"
                                    validate="min:1,max:65535"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол</label>
								<div class="col-xs-8">
									<select name="rpc_server[protocol]" class="form-control">
                                    	<option value="http" {if $rpc_server.protocol == 'http'}selected{/if}>HTTP</option>
                                        <option value="https" {if $rpc_server.protocol == 'https'}selected{/if}>HTTPS</option>
                                    </select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Формат данных</label>
								<div class="col-xs-8">
									<select name="rpc_server[format]" class="form-control">
                                    	<option value="json" {if $rpc_server.format == 'json'}selected{/if}>JSON</option>
                                        <option value="xml" {if $rpc_server.format == 'xml'}selected{/if}>XML</option>
                                    </select>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Разрешенные IP-адреса</label>
								<div class="col-xs-8">
									<input name="rpc_server[allow_from]" type="text" class="form-control" value="{$rpc_server.allow_from}"
									placeholder="любые"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Авторизация</label>
								<div class="col-xs-8">
									<select name="rpc_server[auth][auth_type]" class="form-control">
                                    	<option value="" {if $rpc_server.auth.auth_type == 'none' || $rpc_server.auth.auth_type == ''}selected{/if}>без авторизации</option>
                                        <option value="http_basic" {if $rpc_server.auth.auth_type == 'http_basic'}selected{/if}>HTTP Basic</option>
                                    </select>
								</div>
							</div>
                            {if $rpc_server.auth.auth_type != 'http_basic'}{$disabled= 1}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Логин</label>
								<div class="col-xs-8">
									<input name="rpc_server[auth][login]" type="text" class="form-control" value="{$rpc_server.auth.login}"
                                    auth_type="http_basic" 
                                    validate="non-empty"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Пароль</label>
								<div class="col-xs-8">
									<input name="rpc_server[auth][password]" type="text" class="form-control" value="{$rpc_server.auth.password}"
                                    auth_type="http_basic" 
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group">
								<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
									Настройки диспетчера обработки команд
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-8 control-label">Максимальное число потоков для обработки команд</label>
								<div class="col-xs-4">
									<input name="rpc_server[task_runner][max_thread_count]" type="text" class="form-control" value="{$rpc_server.task_runner.max_thread_count}"
									placeholder="30"
                                    validate="positive,integer"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-8 control-label">Максимальная длина очереди команд</label>
								<div class="col-xs-4">
									<input name="rpc_server[task_runner][queue_size]" type="text" class="form-control" value="{$rpc_server.task_runner.queue_size}"
									placeholder="100"
                                    validate="positive,integer"
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-8 control-label">Размер стека для каждого потока обработки команд [КБайт]</label>
								<div class="col-xs-4">
									<input name="rpc_server[task_runner][stack_size]" type="hidden">
									<input name="stack_size_kb" type="text" class="form-control" value="{if $rpc_server.task_runner.stack_size}{$rpc_server.task_runner.stack_size/1024}{/if}"
									placeholder="1024"
                                    validate="positive,integer"
									>
								</div>
							</div>

						</div>
					</div>
				
				</div>	<!-- /modal-body -->
			
				<div class="modal-footer">
					<div class="row">
						<div class="col-xs-12">
                            <div class="pull-left panel-std-btn">
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный RPC сервер ?" class="btn btn-link btn-delete" value="Удалить" />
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
