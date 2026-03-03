{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				RPC клиенты
			</div>
		</div>
		<div class="form-group" ctl="rpc_client_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td>Перехватываемые вызовы</td>
                    <td>Удаленные вызовы</td>
                    <td>Удаленный хост : порт</td>
                    <td>Протокол</td>
                    <td>Формат данных</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.rpc_client as $c}
					<tr>
						<td>{if $c.method}{$c.method}{else if $c.module}{$c.module}.*{/if}</td>
                        <td>
                        	{if $c.remote_method || $c.remote_module}
	                        	{if $c.remote_method}{$c.remote_method}{else if $c.remote_module}{$c.remote_module}.*{/if}
                            {else}
                            	{if $c.method}{$c.method}{else if $c.module}{$c.module}.*{/if}
                            {/if}
                        </td>
                        <td>{if $c.host}{$c.host}{else}127.0.0.1{/if} : {if $c.port}{$c.port}{else}1113{/if}</td>
                        <td>{if $c.protocol}{$c.protocol|upper}{else}HTTP{/if}</td>
                        <td>{if $c.format}{$c.format|upper}{else}JSON{/if}</td>
						<td><a name="edit_rpc_client" class="btn-link" index="{$c@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_rpc_client" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить RPC клиента</a>

		</div>
{/block}