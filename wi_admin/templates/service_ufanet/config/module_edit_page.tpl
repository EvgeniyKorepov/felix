{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Подключения к сервису &laquo;Ufanet&raquo;
			</div>
		</div>
		<div class="form-group" ctl="service_ufanet_module_edit_page">


			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td style="width:350px">Название подключения</td>
					<td>API URL</td>
					<td>Логин (API)</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{if !$module_config.ufanet_config}
						{if $module_config.login}
						{$module_config.ufanet_config=[$module_config] }
						{/if}
					{/if}
					{foreach $module_config.ufanet_config as $id => $mc}
					<tr>
						<td>
							{$mc.name|escape}
                        </td>
						<td>
							{if $mc.api_url != ''}{$mc.api_url|escape}{else}https://dom.ufanet.ru/api/v3{/if}
                        </td>
						<td>
							{$mc.api_login|escape}
                        </td>
						<td><a name="edit_ufanet_config" class="btn-link" index="{$id}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_ufanet_config" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить подключение к сервису &laquo;Ufanet&raquo;</a>
			
			
			<div class="form-group" style="margin-top:60px" >
				<label class="col-xs-8 control-label">Период синхронизации с серверами &laquo;Ufanet&raquo; (сек)</label>
				<div class="col-xs-4">
					<input name="module_config[update_period]" type="text" class="form-control"
					value="{$module_config.update_period}"
					validate="non-negative,integer"
					placeholder="5"
					>
				</div>
			</div>

        </div>

{/block}