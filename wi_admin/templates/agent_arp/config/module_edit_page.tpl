{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Список маршрутизаторов для авторизации абонентов по IP-MAC
			</div>
		</div>
		<div class="form-group" ctl="agent_arp_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td>Тип маршрутизатора</td>
                    <td>Протокол взаимодействия</td>
                    <td>Параметры подключения</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.router as $r}
					<tr>
						<td>{$r.type|upper}</td>
                        <td>{$r.protocol|upper}</td>
                        <td>
                        	{if $r.protocol == 'local'}
                            	-
                            {else}
	                        	{if $r.address}{$r.address}{else}127.0.0.1{/if}{if $r.port} : {$r.port}{/if}
                            {/if}
                        </td>
						<td><a name="edit_router" class="btn-link" index="{$r@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_router" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить маршрутизатор</a>

		</div>

		<div class="row">
        	<div class="col-md-6">
                <div class="form-group" >
                    <label class="col-xs-8 control-label">Период опроса маршрутизаторов (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[sync_period]" type="text" class="form-control"
                        value="{$module_config.sync_period}"
                        placeholder="10"
                        validate="positive"
                        >
                    </div>
                </div>
			</div>
			<div class="col-md-6">
                <div class="form-group" >
                    <label class="col-xs-8 control-label">Таймаут абонентской сессии (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[session_timeout]" type="text" class="form-control"
                        value="{$module_config.session_timeout}"
                        placeholder="60"
                        validate="positive"
                        >
                    </div>
                </div>
	        </div>
			<div class="col-md-12">
				<div class="form-group">
					<label class="col-xs-1 control-label"></label>
					<div class="checkbox col-xs-11">
					<label>                    	
						<input name="module_config[use_dhcp_leases]" type="hidden" value="" >
						<input name="module_config[use_dhcp_leases]" type="checkbox" value="1"
						{if $module_config.use_dhcp_leases}checked{/if}
						>Использовать данные об аренде IP-адресов (с DHCP сервера) для авторизации абонентов
					</label>
					</div>
				</div>
	        </div>
        </div>

{/block}