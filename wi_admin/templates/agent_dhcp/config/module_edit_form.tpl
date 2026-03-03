{if !$dhcpd}{$dhcpd=[]}{/if}
<div class="window" ctl="agent_dhcp_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров взаимодействия с DHCP сервером
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">

							<div class="form-group">
								<label class="col-xs-4 control-label">Тип DHCP сервера</label>
								<div class="col-xs-8">
                                	{$dhcpd_type=[
											[
												'name'=>'isc-dhcp-server', 
												'filename'=>'/etc/dhcp/dhcpd.conf',
												'leases'=>'/var/lib/dhcp/dhcpd.leases',
												'cmd_restart'=>'(ps -A | grep isc-dhcp-server) || /etc/init.d/isc-dhcp-server restart',
												'cmd_stop'=>'/etc/init.d/isc-dhcp-server stop'
											]
										]
									}
									<select name="dhcpd[type]" class="form-control">
                                    	{foreach $dhcpd_type as $dt}
                                    	<option value="{$dt.name}" 
												filename="{$dt.filename}"
												leases="{$dt.leases}"
												cmd_restart="{$dt.cmd_restart}" 
												cmd_stop="{$dt.cmd_stop}" 
												{if $dhcpd.type == $dt.name}selected{/if}>{$dt.name|upper}</option>
                                        {/foreach}
                                    </select>
								</div>
							</div>
							
							<div class="form-group" >
								<label class="col-xs-4 control-label">Название</label>
								<div class="col-xs-8">
									<input name="dhcpd[name]" type="text" class="form-control"
                                    value="{$dhcpd.name}"
									>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол взаимодействия</label>
								<div class="col-xs-8">
                                	{$dhcpd_protocol=['local','ssh+sftp']}
									<select name="dhcpd[protocol]" class="form-control">
                                    	{foreach $dhcpd_protocol as $dp}
                                    	<option value="{$dp}" {if $dhcpd.protocol == $dp}selected{/if}>{$dp|upper}</option>
                                        {/foreach}
                                    </select>
								</div>
							</div>

                            {if $dhcpd.protocol == 'local' || $dhcpd.protocol == ''}{$disabled= 1}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">IP-адрес</label>
								<div class="col-xs-4">
									<input name="dhcpd[address]" type="text" class="form-control"
                                    value="{$dhcpd.address}"
                                    placeholder="127.0.0.1"
									validate="ip-address"
                                    protocol="ssh+sftp"
                                    {if $disabled}disabled{/if}
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="dhcpd[port]" type="text" class="form-control"
                                    value="{$dhcpd.port}"
                                    validate="min:1,max:65535"
                                    protocol="ssh+sftp"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Логин</label>
								<div class="col-xs-8">
									<input name="dhcpd[login]" type="text" class="form-control"
                                    value="{$dhcpd.login}"
                                    validate="non-empty"
                                    protocol="ssh+sftp"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Пароль</label>
								<div class="col-xs-8">
									<input name="dhcpd[password]" type="password" class="form-control"
                                    value="{$dhcpd.password}"
                                    protocol="ssh+sftp"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>

							<div class="form-group">
								<div class="catalog-section-header2" style="padding-bottom:15px;">
									Конфигурация DHCP сервера
								</div>
							</div>
							
							<div class="form-group">
								<label class="col-xs-4 control-label">Шаблон конфигурации</label>
								<div class="col-xs-8">
									<select field="template" name="dhcpd[config][0][template]" class="form-control">
                                    	{foreach $config_template as $ct}
                                    	<option value="{$ct.filename}" {if $dhcpd.config[0].template == $ct.filename}selected{/if}>
											{$ct.filename}{*if $ct.info} ( {$ct.info} ){/if*}
										</option>
                                        {/foreach}
                                    </select>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label">Путь к файлу конфигурации</label>
								<div class="col-xs-8">
									<input field="filename" name="dhcpd[config][0][filename]" type="text" class="form-control"
                                    value="{$dhcpd.config[0].filename}"
									placeholder=""
									>
								</div>
							</div>
							
							<div class="form-group" >
								<label class="col-xs-4 control-label" style="padding-left: 0;white-space: pre;">Путь к файлу аренды IP адресов</label>
								<div class="col-xs-8">
									<input field="leases" name="dhcpd[leases_filename]" type="text" class="form-control"
                                    value="{$dhcpd.leases_filename}"
									placeholder=""
									>
								</div>
							</div>
							
							<div class="form-group" >
								<label class="col-xs-4 control-label">DNS сервера</label>
								<div class="col-xs-8">
									<input name="dhcpd[dns]" type="text" class="form-control"
                                    value="{$dhcpd.dns}"
									validate="ip-addresses"
									placeholder="8.8.8.8"
									>
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label" >Абонентские подсети</label>
								<div class="col-xs-8">
									
									<textarea {if !$dhcpd.ip_filter}style="display:none"{/if} name="dhcpd[ip_filter]" validate="ip-ranges" class="form-control">{$dhcpd.ip_filter}</textarea>
									<a config_ip_filter {if $dhcpd.ip_filter}style="display:none"{/if} class="btn btn-link"><i class="fa fa-pencil" style="margin-right: 8px;"></i>Задать</a>

								</div>
							</div>
							
							<div class="form-group" >
								<label class="col-xs-4 control-label" >Гостевые подсети</label>
								<div class="col-xs-8">
									
									<textarea {if !$dhcpd.ip_guest}style="display:none"{/if} name="dhcpd[ip_guest]" validate="ip-ranges" class="form-control">{$dhcpd.ip_guest}</textarea>
									<a config_ip_guest {if $dhcpd.ip_guest}style="display:none"{/if} class="btn btn-link"><i class="fa fa-pencil" style="margin-right: 8px;"></i>Задать</a>

								</div>
							</div>

							
							<div class="form-group">
								<div class="catalog-section-header2" style="padding-bottom:15px;">
									Управление DHCP сервером
								</div>
							</div>

							<div class="form-group" >
								<label class="col-xs-4 control-label">Перезапуск сервера</label>
								<div class="col-xs-8">
									<input field="cmd_restart" name="dhcpd[cmd_restart]" type="text" class="form-control"
                                    value="{$dhcpd.cmd_restart}"
									placeholder=""
									>
								</div>
							</div>
							<div class="form-group" >
								<label class="col-xs-4 control-label">Остановка сервера</label>
								<div class="col-xs-8">
									<input field="cmd_stop" name="dhcpd[cmd_stop]" type="text" class="form-control"
                                    value="{$dhcpd.cmd_stop}"
									placeholder=""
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
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный DHCP сервер ?" class="btn btn-link btn-delete" value="Удалить" {if !$dhcpd}disabled{/if}/>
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
