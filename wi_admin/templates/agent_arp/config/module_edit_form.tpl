{if !$router}{$router=[]}{/if}
<div class="window" ctl="agent_arp_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров подключения к маршрутизатору
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-4 control-label">Тип маршрутизатора</label>
								<div class="col-xs-8">
                                	{$router_type=['linux','cisco','juniper','dlink','dlink-dgs3610','mikrotik']}
									<select name="router[type]" class="form-control">
                                    	{foreach $router_type as $rt}
                                    	<option value="{$rt}" {if $router.type == $rt}selected{/if}>{$rt|upper}</option>
                                        {/foreach}
                                    </select>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол взаимодействия</label>
								<div class="col-xs-8">
                                	{$router_protocol=['local','ssh']}
									<select name="router[protocol]" class="form-control">
                                    	{foreach $router_protocol as $rp}
                                    	<option value="{$rp}" {if $router.protocol == $rp}selected{/if}>{$rp|upper}</option>
                                        {/foreach}
                                    </select>
								</div>
							</div>

                            {if $router.protocol == 'local' || $router.protocol == ''}{$disabled= 1}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">IP-адрес</label>
								<div class="col-xs-4">
									<input name="router[address]" type="text" class="form-control"
                                    value="{$router.address}"
                                    placeholder="127.0.0.1"
									validate="ip-address"
                                    protocol="ssh"
                                    {if $disabled}disabled{/if}
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="router[port]" type="text" class="form-control"
                                    value="{$router.port}"
                                    validate="min:1,max:65535"
                                    protocol="ssh"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Логин</label>
								<div class="col-xs-8">
									<input name="router[login]" type="text" class="form-control"
                                    value="{$router.login}"
                                    validate="non-empty"
                                    protocol="ssh"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Пароль</label>
								<div class="col-xs-8">
									<input name="router[password]" type="password" class="form-control"
                                    value="{$router.password}"
                                    protocol="ssh"
                                    {if $disabled}disabled{/if}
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
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный маршрутизатор ?" class="btn btn-link btn-delete" value="Удалить" {if !$router}disabled{/if}/>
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
