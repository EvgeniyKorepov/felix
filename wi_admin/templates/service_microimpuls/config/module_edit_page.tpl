{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Параметры интеграции с сервисом &laquo;Microimpuls (Smarty)&raquo;
			</div>
		</div>
		<div class="form-group" ctl="service_microimpuls_module_edit_page">

        	<div class="col-md-8 col-sm-12">
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Доменное имя сервера Smarty</label>
                    <div class="col-xs-6">
                        <input name="module_config[host]" type="text" class="form-control"
                        value="{$module_config.host}"
                        placeholder="smarty.example.com"
                        >
                    </div>
                </div>				
                <div class="form-group" >
                    <label class="col-xs-6 control-label">ID клиента</label>
                    <div class="col-xs-6">
                        <input name="module_config[client_id]" type="text" class="form-control"
                        value="{$module_config.client_id}"
                        validate="non-empty"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Billing API key</label>
                    <div class="col-xs-6">
                        <input name="module_config[api_key]" type="text" class="form-control"
                        value="{$module_config.api_key}"
                        validate="non-empty"
                        >
                    </div>
                </div>
				<div class="form-group" >
					<label class="col-xs-6 control-label">Протокол / Порт</label>
					<div class="col-xs-3">
						<select name="module_config[protocol]" class="form-control">
							<option value="http" {if $module_config.protocol == 'http'}selected{/if}>HTTP</option>
							<option value="https" {if $module_config.protocol == 'https'}selected{/if}>HTTPS</option>
						</select>
					</div>
					<div class="col-xs-3">
                        <input name="module_config[port]" type="text" class="form-control"
                        value="{$module_config.port}"
						placeholder="443"
                        validate="">
					</div>
				</div>

			</div>
					
			<div class="col-md-8 col-sm-12">
                <div class="form-group" style="margin-top:30px" >
                    <label class="col-xs-8 control-label">Период синхронизации с сервером Smarty (сек)</label>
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