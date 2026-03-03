{extends file='bl_admin/config/module_edit_page.tpl'}

{block name=module_config_form}
	<div ctl="agent_netflow_module_edit_page">
		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Список коллекторов трафика
			</div>
		</div>
		<div class="form-group" >
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td>IP-адрес : порт</td>
                    <td>Протокол</td>
					<td width="1px"></td>
				</tr>
				</thead>
				<tbody name="settings_table_container">
					{foreach $module_config.agent_netflow as $a}
					<tr>
                    	{assign var="listen" value=":"|explode:$a.listen}
						<td>{$listen[0]}&nbsp;:&nbsp;{if $listen[1]}{$listen[1]}{else}2055{/if}</td>
                        <td>Netflow 5</td>
						<td><a name="edit_tc" class="btn-link" index="{$a@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_tc" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить коллектор трафика</a>

		</div>

		<div class="form-group">
			<div class="catalog-page-header" style="padding-bottom:15px;">
				Правила классификации трафика
			</div>
		</div>
		<div class="form-group">
			<table class="table table-frame table-hover" >
				<thead>
				<tr>
					<td width="1px"></td>
                    <td style="width:40px"></td>
                    <td>Класс трафика</td>
                    <td>IP-адрес источника</td>
                    <td>IP-адрес приемника</td>
                    <td width="1px"></td>
				</tr>
				</thead>
				<tbody name="rules">
					{foreach $module_config.traffic_selector.rule as $r}
					<tr>
                        <td><a name="up_rule" class="btn-link" index="{$r@index}"><i class="fa fa-caret-up"></i></a></td>
                        <td><a name="down_rule" class="btn-link" index="{$r@index}"><i class="fa fa-caret-down"></i></a></td>
                        <td>
                        	{if $r.traffic_class_id}
                        		{$service_inet_traffic_class[$r.traffic_class_id].name}
                            {else}
                            	Неучитываемый трафик
                            {/if}
                            {if $r.comment}
                            <i class="comment">{$r.comment}</i>
                            {/if}
                        </td>
                        <td>{$r.src_ip_range|replace:"\n":' '|replace:' ':'<br>'}</td>
                        <td>{$r.dst_ip_range|replace:"\n":' '|replace:' ':'<br>'}</td>
						<td><a name="edit_rule" class="btn-link" index="{$r@index}"><i class="fa fa-pencil"></i></a></td>
					</tr>
					{/foreach}
				</tbody>
			</table>

			<a name="add_rule" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить правило классификации трафика</a>

		</div>

		<div class="row">
        	<div class="col-sm-6">
                <div class="form-group" >
                    <label class="col-xs-8 control-label">Период опроса коллекторов трафика (сек)</label>
                    <div class="col-xs-4">
                        <input name="module_config[sync_period]" type="text" class="form-control"
                        value="{$module_config.sync_period}"
                        placeholder="5"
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
	</div>
{/block}