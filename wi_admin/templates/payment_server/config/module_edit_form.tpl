{if !$payment_server}{$payment_server=[]}{/if}
<div class="window" ctl="payment_server_module_edit_form">
	<div class="modal-dialog modal-md">
		<div class="modal-content">
			<form name="fm_module_config">
				<input name="__trim_input" type="hidden" value="1" />
	
				<div class="modal-header">
					<button name="btn_close" type="button" class="close"><span>&times;</span></button>
					<h4 class="modal-title">
					Редактирование параметров сервера приема платежей
					</h4>
				</div>
	
				<div class="modal-body form-horizontal">
	
					<div class="row form-inner">		
						<div class="col-sm-12">
							<div class="form-group">
                            	{assign var="listen" value=":"|explode:$payment_server.listen}
								<label class="col-xs-4 control-label">IP-адрес</label>
								<div class="col-xs-4">
									<input name="payment_server_ip" type="text" class="form-control" value="{if $listen[0]}{$listen[0]}{else}0.0.0.0{/if}"
									validate="non-empty,ip-address"
									>
								</div>
								<label class="col-xs-1 control-label">порт</label>
								<div class="col-xs-3">
									<input name="payment_server_port" type="text" class="form-control" value="{$listen[1]}"
									placeholder="8000"
                                    validate="min:1,max:65535"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Описание</label>
								<div class="col-xs-8">
									<input name="payment_server[info]" type="text" class="form-control" value="{$payment_server.info|escape}">
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Протокол</label>
								<div class="col-xs-8">
									<select name="payment_server[protocol]" class="form-control">
                                    	<option value="http" {if $payment_server.protocol == 'http'}selected{/if}>HTTP</option>
                                        <option value="https" {if $payment_server.protocol == 'https'}selected{/if}>HTTPS</option>
                                    </select>
								</div>
							</div>
							{if $payment_server.protocol != 'https'}{$https_disabled= 1}{/if}
							<div name="https_security_settings" style="{if $https_disabled}display:none{/if}">
								<div class="form-group">
									<label class="col-xs-4 control-label">Протокол шифрования</label>
									<div class="col-xs-8">
										<select name="payment_server[security_protocol]" class="form-control">
											{$sp=$payment_server.security_protocol}
											<option value="" {if $sp == '' || $sp == 'TLS'}selected{/if}>Автоопределение (TLS 1.0-1.3)</option>
											<option value="TLS 1.2" {if $sp == 'TLS 1.2'}selected{/if}>TLS 1.2</option>
											<option value="TLS 1.1" {if $sp == 'TLS 1.1'}selected{/if}>TLS 1.1</option>
											<option value="TLS 1.0" {if $sp == 'TLS 1.0' || $sp == 'TLS 1'}selected{/if}>TLS 1.0</option>
										</select>
									</div>
								</div>
								{if $payment_server.public_key == '' || $payment_server.private_key == ''}{$use_default_keys= 1}{/if}
								<div class="form-group">
									<label class="col-xs-4 control-label"></label>
									<div class="checkbox col-xs-8">
										<label>                    	
											<input name="use_default_keys" type="checkbox" value="1" {if $use_default_keys}checked{/if}>
											Использовать встроенные ключи шифрования
										</label>
									</div>
								</div>
								<div name="custom_key_paths" style="{if $use_default_keys}display:none{/if}">
									<div class="form-group">
										<label class="col-xs-4 control-label">Публичный ключ</label>
										<div class="col-xs-8">
											<input name="payment_server[public_key]" type="text" class="form-control" value="{$payment_server.public_key}"
											placeholder="Путь к файлу публичного ключа/цепочки (в формате PEM)"
											>
										</div>
									</div>
									<div class="form-group">
										<label class="col-xs-4 control-label">Секретный ключ</label>
										<div class="col-xs-8">
											<input name="payment_server[private_key]" type="text" class="form-control" value="{$payment_server.private_key}"
											placeholder="Путь к файлу секретного ключа (в формате PEM)"
											>
										</div>
									</div>
								</div>
							</div>

							<div class="form-group">
								<label class="col-xs-4 control-label">Разрешенные IP-адреса</label>
								<div class="col-xs-8">
									<input name="payment_server[allow_from]" type="text" class="form-control" value="{$payment_server.allow_from}"
									placeholder="любые"
									validate="ip-ranges"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Авторизация</label>
								<div class="col-xs-8">
									<select name="payment_server[auth][auth_type]" class="form-control">
                                    	<option value="" {if $payment_server.auth.auth_type == 'none' || 
                                        $payment_server.auth.auth_type == ''}selected{/if}>без авторизации</option>
                                        <option value="http_basic" {if $payment_server.auth.auth_type == 'http_basic'}selected{/if}>HTTP Basic</option>
                                    </select>
								</div>
							</div>
                            {if $payment_server.auth.auth_type != 'http_basic'}{$disabled= 1}{/if}
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Логин</label>
								<div class="col-xs-8">
									<input name="payment_server[auth][login]" type="text" class="form-control" value="{$payment_server.auth.login}"
                                    auth_type="http_basic" 
                                    validate="non-empty"
                                    {if $disabled}disabled{/if}
									>
								</div>
							</div>
							<div class="form-group" style="{if $disabled}display:none{/if}">
								<label class="col-xs-4 control-label">Пароль</label>
								<div class="col-xs-8">
									<input name="payment_server[auth][password]" type="password" class="form-control" value="{$payment_server.auth.password}"
                                    auth_type="http_basic" 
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
                                <input name="btn_delete" type="button" confirm="Вы действительно хотите удалить данный сервер приема платежей ?" class="btn btn-link btn-delete" value="Удалить"  {if !$payment_server}disabled{/if}/>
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
