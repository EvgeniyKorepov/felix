{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Список модулей для взаимодействия по RPC
			</div>
		</div>
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:5px;">
				Услуга &laquo;Интернет&raquo;
			</div>
		</div>
		<div class="form-group" ctl="agent_rpc_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td>Имя модуля BRAS</td>
                    <td>Обрабатываемые IP-адреса</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.nas as $n}
					<tr>
						<td>{$n.module}</td>
                        <td>{$n.managed_addresses}</td>
						<td><a name="edit_nas" class="btn-link" index="{$n@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_nas" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить модуль BRAS</a>

		</div>

		<div class="row">
        	<div class="col-md-6">
                <div class="form-group" >
                    <label class="col-xs-8 control-label">Период синхронизации (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[sync_period]" type="text" class="form-control"
                        value="{$module_config.sync_period}"
                        placeholder="10"
                        validate="positive"
                        >
                    </div>
                </div>
                <div class="form-group" >
                    <label class="col-xs-8 control-label">Период записи данных сессии (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[session_save_period]" type="text" class="form-control"
                        value="{$module_config.session_save_period}"
                        placeholder="60"
                        validate="positive"
                        >
                    </div>
                </div>
	        </div>
        </div>

{/block}