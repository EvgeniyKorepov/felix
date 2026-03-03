
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$dhcp_leases.limit_rows
	limit_offset=$dhcp_leases.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.dhcp_leases.column}

{function name=column_header}
		{if $column[$column_var]}
			<td>
				<a column="{$column_var}">{if $dhcp_leases.sort == $column_var}<i class="fa fa-sort-{($dhcp_leases.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
				</a>
			</td>
		{/if}
{/function}


<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Список аренды IP-адресов
</div>


<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 						column_var='id'}
		{call name=column_header column_name='Агент' 					column_var='agent_id'}
		{call name=column_header column_name='MAC' 						column_var='mac'}
		{call name=column_header column_name='Выданный IP' 				column_var='ip'}
		{call name=column_header column_name='Дата начала аренды' 		column_var='starts'}
		{call name=column_header column_name='Дата последнего продления' column_var='renew'}
		{call name=column_header column_name='Дата окончания аренды' 	column_var='ends'}
		{call name=column_header column_name='Гостевой доступ' 				column_var='guest'}
		<td width="10%" class="hidden-md hidden-sm"></td>
	</tr>
	</thead>
	<tbody>
	{foreach $dhcp_lease as $l}
		<tr>
			{if $column['id']}
				<td>{$l.id}</td>
			{/if}
			{if $column['agent_id']}
				<td>{$agent[$l.agent_id].name}</td>
			{/if}
			{if $column['mac']}
				<td>{$l.mac}</td>
			{/if}
			{if $column['ip']}
				<td>{$l.ip}</td>
			{/if}
			{if $column['starts']}
				<td>{$l.starts|date_format:$i18n.date_format.datetime_sec}</td>
			{/if}
			{if $column['renew']}
				<td>{if $l.renew}{$l.renew|date_format:$i18n.date_format.datetime_sec}{/if}</td>
			{/if}
			{if $column['ends']}
				<td>{$l.ends|date_format:$i18n.date_format.datetime_sec}</td>
			{/if}
			{if $column['guest']}
				<td>{if $l.guest}Да{/if}</td>
			{/if}
			<td class="hidden-md hidden-sm"></td>
		</tr>
	{/foreach}
	</tbody>
</table>





<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено арендованных IP-адресов: <b>{$total.count-0}</b>
			</label>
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
						name="dhcp_leases[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $dhcp_leases.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

