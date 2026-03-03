{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				RPC серверы
			</div>
		</div>
		<div class="form-group" ctl="rpc_server_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td style="width:150px">IP-адрес : порт</td>
                    <td>Протокол</td>
                    <td>Формат данных</td>
                    <td>Разрешенные IP-адреса</td>
                    <td>Авторизация</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.rpc_server as $s}
					<tr>
                    	{assign var="listen" value=":"|explode:$s.listen}
						<td>{$listen[0]}&nbsp;:&nbsp;{if $listen[1]}{$listen[1]}{else}1113{/if}</td>
                        <td>{if $s.protocol}{$s.protocol|upper}{else}HTTP{/if}</td>
                        <td>{if $s.format}{$s.format|upper}{else}JSON{/if}</td>
                        <td>{if $s.allow_from}{$s.allow_from}{else}любые{/if}</td>
                        <td>{if !$s.auth || $s.auth.auth_type == 'none'}
                        	без авторизации
                            {else}
                            	{if $s.auth.auth_type == 'http_basic'}
                                	HTTP Basic
                                {else}
                                	{$s.auth.auth_type}
                                {/if}
                            {/if}
                        </td>
						<td><a name="edit_rpc_server" class="btn-link" index="{$s@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_rpc_server" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить RPC сервер</a>

		</div>
{/block}