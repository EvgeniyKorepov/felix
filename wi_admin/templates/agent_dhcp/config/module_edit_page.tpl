{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Список DHCP серверов
			</div>
		</div>
		<div class="form-group" ctl="agent_dhcp_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td style="width:20%">Тип DHCP сервера</td>
					<td>Название</td>
                    <td style="width:25%">Шаблон конфигурации</td>
                    <td style="width:25%">Параметры подключения</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.dhcpd as $d}
					<tr>
						<td>{$d.type|upper}</td>
						<td>{$d.name}</td>
                        <td>{$d.config[0].template}</td>
                        <td>{$d.protocol|upper}
                        	{if $d.protocol == 'local'}
                            {else}
	                        	: {if $d.address}{$d.address}{else}127.0.0.1{/if}{if $d.port} : {$d.port}{/if}
                            {/if}
                        </td>
						<td><a name="edit_dhcpd" class="btn-link" index="{$d@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_dhcpd" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить DHCP сервер</a>

		</div>

		<div class="row" style="margin-bottom: 30px;">
            <div class="col-md-6">
                <div class="form-group" >
                    <label class="col-xs-8 control-label">Период синхронизации с серверами (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[sync_period]" type="text" class="form-control"
                        value="{$module_config.sync_period}"
                        placeholder="10"
                        validate="positive"
                        >
                    </div>
                </div>
            </div>
        </div>

		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Шаблоны конфигураций DHCP серверов
			</div>
		</div>
		<div class="form-group" ctl="agent_dhcp_module_edit_page">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td style="width:30%">Имя файла</td>
                    <td>Описание</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $config_template as $ct}
					<tr>
						<td>{if $ct.type == 'template'}<i class="fa fa-lock" style="color:#777;margin-right:8px"></i>{/if}{$ct.filename}</td>
                        <td>{$ct.info}</td>
						<td><a name="edit_config_template" class="btn-link" filename="{$ct.filename}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_config_template" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить шаблон конфигурации</a>

		</div>


{/block}