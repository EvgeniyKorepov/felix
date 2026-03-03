{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Параметры интеграции с сервисом &laquo;Wink&raquo;
			</div>
		</div>
		<div class="form-group" ctl="service_wink_module_edit_page">


			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td style="width:350px">Описание</td>
					<td>Логин (API)</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{if !$module_config.wink_config}
						{if $module_config.login}
						{$module_config.wink_config=[$module_config] }
						{/if}
					{/if}
					{foreach $module_config.wink_config as $id => $mc}
					<tr>
						<td>
							{$mc.name|escape}
                        </td>
						<td>
							{$mc.api_login|escape}
                        </td>
						<td><a name="edit_wink_config" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_wink_config" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить подключение к сервису Wink</a>
			
			
			<div class="form-group" style="margin-top:60px" >
				<label class="col-xs-10 control-label">Период синхронизации с сервером Wink (сек)</label>
				<div class="col-xs-2">
					<input name="module_config[update_period]" type="text" class="form-control"
					value="{$module_config.update_period}"
					validate="non-negative,integer"
					placeholder="10"
					>
				</div>
			</div>

        </div>

{/block}