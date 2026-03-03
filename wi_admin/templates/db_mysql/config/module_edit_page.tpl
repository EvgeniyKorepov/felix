{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Параметры интеграции с СУБД MySQL/MariaDB
			</div>
		</div>
		<div class="form-group" ctl="db_mysql_module_edit_page">

        	<div class="col-md-8 col-sm-12">
                <div class="form-group" >
                    <label class="col-xs-6 control-label">IP или доменное имя сервера СУБД</label>
                    <div class="col-xs-6">
                        <input name="module_config[host]" type="text" class="form-control"
                        value="{$module_config.host}"
						placeholder="127.0.0.1"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Порт</label>
                    <div class="col-xs-6">
                        <input name="module_config[port]" type="text" class="form-control"
                        value="{$module_config.port}"
						placeholder="3306"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Логин</label>
                    <div class="col-xs-6">
                        <input name="module_config[user]" type="text" class="form-control"
                        value="{$module_config.user}"
						placeholder="по умолчанию"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-6 control-label">Пароль</label>
                    <div class="col-xs-6">
                        <input name="module_config[passwd]" type="text" class="form-control"
                        value="{$module_config.passwd}"
						placeholder="по умолчанию"
                        >
                    </div>
                </div>

	        </div>
        </div>

{/block}