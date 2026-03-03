{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Список маршрутизаторов Mikrotik
			</div>
		</div>
		<div class="form-group" ctl="agent_mikrotik_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
                    <td style="width:200px">IP:порт (Mikrotik API)</td>
					<td>Описание</td>
					<td>Абонентские IP-адреса</td>
					<td>SSL</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.router as $r}
					<tr>
                        <td>
                        	{if $r.address}{$r.address}{else}127.0.0.1{/if} : {if $r.port}{$r.port}{else}{if $r.ssl}8729{else}8728{/if}{/if}
                        </td>
						<td>
							{$r.comment|escape}
						</td>
						<td>
							{$r.managed_ips}
						</td>
						<td>
							{if $r.ssl}да{else}-{/if}
						</td>
						<td><a name="edit_router" class="btn-link" index="{$r@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_router" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить маршрутизатор Mikrotik</a>

		</div>
		<div class="form-group" >
			<label class="col-xs-6 control-label">Период синхронизации с базой данных (сек)</label>
			<div class="col-xs-2">
				<input name="module_config[service_inet][sync_period]" type="text" class="form-control"
				value="{$module_config.service_inet.sync_period}"
				placeholder="15"
				validate="positive"
				>
			</div>
		</div>


{/block}