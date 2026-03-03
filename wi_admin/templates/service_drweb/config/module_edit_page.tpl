{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Параметры интеграции с Dr.Web AV-Desk
			</div>
		</div>
		<div class="form-group" ctl="service_drweb_module_edit_page">

			<div class="col-sm-12">
				<div class="form-group">
					<label class="col-xs-4 control-label">IP или имя сервера Dr.Web AV-Desk</label>
					<div class="col-xs-4">
						<input name="module_config[host]" type="text" class="form-control" value="{$module_config.host}"
						validate="non-empty"
						>
					</div>
					<label class="col-xs-1 control-label">Протокол</label>
					<div class="col-xs-3">
						<select name="module_config[protocol]" class="form-control">
							<option value="http" {if $module_config.protocol == 'http'}selected{/if}>HTTP (порт: 9080)</option>
							<option value="https" {if $module_config.protocol == 'https'}selected{/if}>HTTPS (порт: 9081)</option>
						</select>
					</div>
				</div>

				<div class="form-group">
					<label class="col-xs-4 control-label">Версия Web API</label>
					<div class="col-xs-4">
						<select class="form-control">
							<option>4.1</option>
						</select>
					</div>
				</div>
			
				<div class="form-group">
					<label class="col-xs-4 control-label">Логин для доступа к Web API</label>
					<div class="col-xs-4">
						<input name="module_config[login]" type="text" class="form-control" value="{$module_config.login}"
						validate="non-empty"
						>
					</div>
				</div>
				<div class="form-group">
					<label class="col-xs-4 control-label">Пароль для доступа к Web API</label>
					<div class="col-xs-4">
						<input name="module_config[password]" type="text" class="form-control" value="{$module_config.password}"
						>
					</div>
				</div>


				<div class="form-group" style="margin-top:60px" >
                    <label class="col-xs-6 control-label">Период синхронизации с сервером Dr.Web AV-Desk (сек)</label>
                    <div class="col-xs-2">
                        <input name="module_config[update_period]" type="text" class="form-control"
                        value="{$module_config.update_period}"
                        validate="positive"
                        placeholder="30"
                        >
                    </div>
                </div>

	        </div>
        </div>

{/block}