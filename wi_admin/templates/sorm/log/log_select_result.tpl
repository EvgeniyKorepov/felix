{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$log_select.limit_rows
	limit_offset=$log_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.sorm_log_select.column}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $log_select.sort == $column_var}<i class="fa fa-sort-{($log_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные записи
</div>


<table name="log_table" class="table table-bordered table-striped table-sortable table-hover table-device" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID'						column_var='log.id'}
		{call name=column_header column_name='Подключение'				column_var='log.system_id'}
		{call name=column_header column_name='Время выгрузки'			column_var='log.date_start'}
		{call name=column_header column_name='Справочник'				column_var='log.registry_id'}
		{call name=column_header column_name='Файл' 					column_var='log.url'}
		{call name=column_header column_name='Размер данных' 			column_var='log.data_size'}
		{call name=column_header column_name='Статус'					column_var='log.status'}
		{call name=column_header column_name='Доп. информация'			column_var='log.error_info'}
	</tr>
	</thead>
{$system_type_name_len=$system_type_name|strlen+1}
{foreach $log as $l}
	<tr>	
		{if $column['log.id']}
			<td>
				{$l.id}
			</td>
		{/if}
		{if $column['log.system_id']}
			<td>
				{if $sorm_system[$l.system_id].name}
				{$sorm_system[$l.system_id].name|escape} <sup>
				{else}
				ИС СОРМ-3
				{/if}
			</td>
		{/if}
		{if $column['log.date_start']}
			<td>
				{$l.date_start|date_format:$i18n.date_format.date} <sup>{$l.date_start|date_format:$i18n.date_format.time_sec}</sup>
			</td>
		{/if}
		{if $column['log.registry_id']}
			<td>
				{$registry[$l.registry_id].name}
			</td>
		{/if}
		{if $column['log.url']}
			<td>
				{$l.url}
			</td>
		{/if}
		{if $column['log.data_size']}
			<td>
				{$l.data_size}
			</td>
		{/if}
		{if $column['log.status']}
			<td>
				<nobr><i class="fa fa-circle fa-upload-status" status="{$l.status}"></i>{$upload_status[$l.status]}</nobr>
			</td>
		{/if}
		{if $column['log.error_info']}
			<td>
				{$l.error_info}
			</td>
		{/if}
	</tr>
{/foreach}
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано записей: <b>{$total.count}</b></label>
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
						name="log_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $log_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

