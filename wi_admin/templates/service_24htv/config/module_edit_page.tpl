{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Параметры интеграции с ОТТ сервисом &laquo;24часаТВ&raquo;
			</div>
		</div>
		<div class="form-group" ctl="service_24htv_module_edit_page">

        	<div class="col-md-8 col-sm-12">
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Имя сервера 24часаТВ</label>
                    <div class="col-xs-6">
                        <input name="module_config[host]" type="text" class="form-control"
                        value="{$module_config.host}"
                        placeholder="api.24h.tv"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Авторизационный токен для доступа к API</label>
                    <div class="col-xs-6">
                        <input name="module_config[api_key]" type="text" class="form-control"
                        value="{$module_config.api_key}"
                        validate="non-empty"
                        >
                    </div>
                </div>
				<div class="form-group">
					<input name="module_config[is_provider_free]" type="hidden" value="">
					<label class="col-xs-1 control-label"></label>
					<div class="checkbox col-xs-11">
					<label>                    	
						<input name="module_config[is_provider_free]" type="checkbox" value="1"
						{if $module_config.is_provider_free}checked{/if}
						>Отключить привязку учетных записей к диапазону IP-адресов провайдера
					</label>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-1 control-label"></label>
					<div class="checkbox col-xs-11">
					<label>                    	
						<input name="cb_papi_server" type="checkbox" value="1"
						{if $module_config.papi_server}checked{/if}
						>Включить обработчик обратных запросов от сервера 24часаТВ
					</label>
					</div>
				</div>

				</div>
				
				
				<div class="col-md-8 col-sm-12" name="papi_server" {if !$module_config.papi_server}style="display: none"{/if} >
					<div class="form-group">
						<div class="catalog-page-header" style="padding-bottom:15px; padding-top:15px">
							Настройки обработчика обратных запросов от сервера 24часаТВ
						</div>
					</div>
					<div class="form-group">
						<input type="hidden" name="module_config[papi_server][listen]" value="{$module_config.papi_server.listen}">
						{assign var="listen" value=":"|explode:$module_config.papi_server.listen}
						<label class="col-xs-4 control-label">IP-адрес сервера</label>
						<div class="col-xs-4">
							<input name="papi_server_ip" type="text" class="form-control" value="{if $listen[0]}{$listen[0]}{else}0.0.0.0{/if}"
							validate="non-empty,ip-address"
							>
						</div>
						<label class="col-xs-1 control-label">порт</label>
						<div class="col-xs-3">
							<input name="papi_server_port" type="text" class="form-control" value="{$listen[1]}"
							placeholder="7011"
							validate="min:1,max:65535"
							>
						</div>
					</div>

					<div class="form-group">
						<label class="col-xs-4 control-label">Протокол</label>
						<div class="col-xs-8">
							<select name="module_config[papi_server][protocol]" class="form-control">
								<option value="http" {if $module_config.papi_server.protocol == 'http'}selected{/if}>HTTP</option>
								<option value="https" {if $module_config.papi_server.protocol == 'https'}selected{/if}>HTTPS</option>
							</select>
						</div>
					</div>
					{if $module_config.papi_server.protocol != 'https'}{$https_disabled= 1}{/if}
					<div name="https_security_settings" style="{if $https_disabled}display:none{/if}">
						<div class="form-group">
							<label class="col-xs-4 control-label">Протокол шифрования</label>
							<div class="col-xs-8">
								<select name="module_config[papi_server][security_protocol]" class="form-control">
									{$sp=$module_config.papi_server.security_protocol}
									<option value="" {if $sp == '' || $sp == 'TLS'}selected{/if}>Автоопределение (TLS 1.0-1.3)</option>
									<option value="TLS 1.2" {if $sp == 'TLS 1.2'}selected{/if}>TLS 1.2</option>
									<option value="TLS 1.1" {if $sp == 'TLS 1.1'}selected{/if}>TLS 1.1</option>
									<option value="TLS 1.0" {if $sp == 'TLS 1.0' || $sp == 'TLS 1'}selected{/if}>TLS 1.0</option>
								</select>
							</div>
						</div>
						{if $module_config.papi_server.public_key == '' || $module_config.papi_server.private_key == ''}{$use_default_keys= 1}{/if}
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
									<input name="module_config[papi_server][public_key]" type="text" class="form-control" value="{$module_config.papi_server.public_key}"
									placeholder="Путь к файлу публичного ключа/цепочки (в формате PEM)"
									>
								</div>
							</div>
							<div class="form-group">
								<label class="col-xs-4 control-label">Секретный ключ</label>
								<div class="col-xs-8">
									<input name="module_config[papi_server][private_key]" type="text" class="form-control" value="{$module_config.papi_server.private_key}"
									placeholder="Путь к файлу секретного ключа (в формате PEM)"
									>
								</div>
							</div>
						</div>
					</div>
					
					
					<div class="form-group">
						<label class="col-xs-4 control-label">URL-путь</label>
						<div class="col-xs-8">
							<input name="module_config[papi_server][url_path]" type="text" class="form-control" value="{$module_config.papi_server.url_path|escape}"
							placeholder="любой"
							>
						</div>
					</div>
					
					<div class="form-group">
						<label class="col-xs-4 control-label">Разрешенные IP-адреса</label>
						<div class="col-xs-8">
							<input name="module_config[papi_server][allow_from]" type="text" class="form-control" value="{$module_config.papi_server.allow_from}"
							placeholder="любые"
							validate="ip-ranges"
							>
						</div>
					</div>

				</div>
				
				
				
				</div>
					
				<div class="col-md-8 col-sm-12">
				
				
				
                <div class="form-group" style="margin-top:30px" >
                    <label class="col-xs-8 control-label">Период синхронизации с сервером 24часаТВ (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[update_period]" type="text" class="form-control"
                        value="{$module_config.update_period}"
                        validate="positive"
                        placeholder="5"
                        >
                    </div>
                </div>

	        </div>
        </div>

{/block}