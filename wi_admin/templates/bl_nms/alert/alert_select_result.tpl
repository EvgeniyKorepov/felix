{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$alert_select.limit_rows
	limit_offset=$alert_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.alert_select.column}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $alert_select.sort == $column_var}<i class="fa fa-sort-{($alert_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные аварии
</div>


<table name="alert_table" class="table table-bordered table-striped table-sortable table-hover table-device" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='Начало аварии'			column_var='alert.date_open'}
		{call name=column_header column_name='Окончание аварии'		 	column_var='alert.date_close'}
		{call name=column_header column_name='Длительность аварии'		column_var='alert.duration'}
		{call name=column_header column_name='Тип аварии' 				column_var='alert.alert_type'}
		{call name=column_header column_name='IP оборудования' 			column_var='alert.device'}
		{call name=column_header column_name='Адрес'					column_var='alert.address.name'}
		{call name=column_header column_name='Комментарий к аварии'		column_var='alert.info'}
	</tr>
	</thead>
{foreach $alert as $a}
	<tr>	
		{if $column['alert.date_open']}
			<td>
				{$a.date_open|date_format:$i18n.date_format.time}&nbsp;&nbsp;{$a.date_open|date_format:$i18n.date_format.date}
			</td>
		{/if}
		{if $column['alert.date_close']}
			<td class="alert-state" state="{if $a.date_close}1{else}{$a.sensor.alert_state}{/if}">{if $a.date_close}
				{$a.date_close|date_format:$i18n.date_format.time}&nbsp;&nbsp;{$a.date_close|date_format:$i18n.date_format.date}
				{else}
				<i class="fa fa-warning" ></i>{$sensor_state[$a.sensor.alert_state]}
				{/if}
			</td>
		{/if}
		{if $column['alert.duration']}
			{if $a.date_close}
				{$duration=$a.date_close-$a.date_open}
			{else}
				{$duration=$smarty.now-$a.date_open}
			{/if}
			<td>
				{$d=(int)($duration/86400)}
				{$h=(int)(($duration-$d*86400)/3600)}
				{$m=(int)(($duration-$d*86400-$h*3600)/60)}
				{$s=(int)($duration-$d*86400-$h*3600-$m*60)}
				{if $d}{$d} д {/if}{if $h}{$h} ч {/if}{if $m}{$m} мин {/if}{if $s}{$s} сек{/if}
			</td>
		{/if}
		{if $column['alert.alert_type']}
			<td>{$a.sensor.alert_name}</td>
		{/if}
		{if $column['alert.device']}
			<td class="td-link"><a device_id="{$a.device.id}">{$a.device.ip}</a></td>
		{/if}
		{if $column['alert.address.name']}
			<td>{$a.address.name}</td>
		{/if}
		{if $column['alert.info']}
			<td><span>{$a.info|escape}</span><a edit_alert_info alert_id="{$a.id}"><i class="fa fa-pencil"></i></a></td>
		{/if}
	</tr>
{/foreach}
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано аварий: <b>{$total.count}</b></label>
	</div>
	<div class="col-sm-9">
		{if $page_numbers.pages_count > 1}
		{if $page_numbers.first_page > 1}{$begin_offset= 2}{else}{$begin_offset= 0}{/if}
		{if $page_numbers.last_page < $page_numbers.pages_count}{$end_offset= 2}{else}{$end_offset= 0}{/if}
	
		<nav class="pull-right" style="margin-left: 60px;" name="pagination">
			<ul class="pagination pagination-sm">
				<li {if $page_numbers.prev_page}page="{$page_numbers.prev_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Предыдущая</span></a>
				</li>

				{if $begin_offset}
					<li page="1"><a>1</a></li>
					<li class="disabled"><a><b>&hellip;</b></a></li>
				{/if}

				{for $i=($page_numbers.first_page+$begin_offset) to ($page_numbers.last_page-$end_offset)}
					<li {if $i == $page_numbers.active_page}class="active"{else}page="{$i}"{/if}><a>{$i}</a></li>
				{/for}

				{if $end_offset}
					<li class="disabled"><a><b>&hellip;</b></a></li>
					<li page="{$page_numbers.pages_count}"><a>{$page_numbers.pages_count}</a></li>
				{/if}
				
				<li {if $page_numbers.next_page}page="{$page_numbers.next_page}"{else}class="disabled"{/if}>
					<a><span aria-hidden="true">Следующая</span></a>
				</li>
			</ul>
		</nav>
		{/if}
		<div class="pull-right limit_rows">
			<div class="form-group" style="padding: 20px 0;">
				<div class="input-group col-xs-12">
					<span class="input-group-addon" style="background-color: transparent; border: none;">
						<label class="control-label" style="margin-top:2px;" >Записей на странице</label>
					</span>
					<select
						name="alert_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $alert_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

