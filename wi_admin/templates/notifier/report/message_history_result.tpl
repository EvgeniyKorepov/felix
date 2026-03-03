
{include file="common/i18n/i18n.tpl"}

{if !$message_history}{$message_history= []}{/if}

{get_page_numbers
	limit_rows=$message_history.limit_rows
	limit_offset=$message_history.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.column}

{function name=column_header}
		{if $column[$column_var]}
			<td>
				<a column="{$column_var}">{if $message_history.sort == $column_var}<i class="fa fa-sort-{($message_history.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
				</a>
			</td>
		{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные уведомления
</div>

<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
		<tr>
			{if $column['message.id']}<td style="width:80px">ID</td>{/if}
			{if $column['message.date_add']}<td>Дата создания</td>{/if}
			{if $column['message.date_send']}<td>Дата отправки</td>{/if}
			{if $column['message.date_del']}<td>Дата удаления</td>{/if}
			{if $column['message.delivery']}<td>Тип доставки</td>{/if}
			{if $column['message.gateway']}<td>Шлюз</td>{/if}
			{if $column['message.num']}<td>Номер</td>{/if}			
			{if $column['message.message_type']}<td>Тип уведомления</td>{/if}
			{if $column['message.customer.name']}<td>Абонент</td>{/if}
			{if $column['message.message']}<td style="width: 390px">Текст уведомления</td>{/if}
			{if $column['message.initiator']}<td>Инициатор</td>{/if}
			{if $column['message.send_status']}<td>Статус</td>{/if}
		</tr>
	</thead>
	<tbody>
	{foreach $message as $m}
	<tr>	
		{if $column['message.id']}
			<td>{$m.id}</td>
		{/if}


		{if $column['message.date_add']}
			<td >
				{$m.date_add|date_format:$i18n.date_format.date} <sup>{$m.date_add|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}

		{if $column['message.date_send']}
			<td >
				{$m.date_send|date_format:$i18n.date_format.date} <sup>{$m.date_send|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}

		{if $column['message.date_del']}
			<td >
				{$m.date_del|date_format:$i18n.date_format.date} <sup>{$m.date_del|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}

		{if $column['message.delivery']}
			<td>{$notify_delivery[$m.delivery].name}</td>
		{/if}

		{if $column['message.gateway']}
			<td>
				{if $gateway && $gateway[$m.delivery] && $m.gateway != ''}
				{$gateway[$m.delivery][$m.gateway]}
				{/if}
			</td>
		{/if}
		
		{if $column['message.num']}
			<td>{$m.num}</td>
		{/if}

		{if $column['message.message_type']}
			<td><a class="message-info-link" message_id="{$m.id}"><i class="fa fa-info-circle" style="margin-right:8px"></i>{if $m.message_type != ''}{$message_type[$m.message_type].name}{else}-{/if}</a></td>
		{/if}

		{if $column['message.customer.name']}
			<td><a class="select_result" customer_id="{$m.customer_id}">{$m.customer.name}</a></td>
		{/if}

		{if $column['message.message']}
			<td>		

				{if $m.message|escape|mb_strlen > 40}
					{$m.message|mb_substr:0:40|escape}<span class="object-info-min">
					...
					</span><span class="object-info-more">
						ещё
					</span><span class="object-info-extra">{$m.message|mb_substr:40|escape}</span>
					<span class="object-info-less">
						свернуть
					</span>
				{else}
					{$m.message|escape}
				{/if}
			</td>		
		{/if}

		{if $column['message.initiator']}
		<td>
			{$initiator_type[$m.initiator_type]}
			{if $m.initiator_type == 1}
				(&nbsp;{if $m.admin.name}{$m.admin.name}{else}{$m.admin.login}{/if}&nbsp;)
			{/if}
		</td>
		{/if}

		{if $column['message.send_status']}
			<td class="message-info-link" message_id="{$m.id}"><nobr><i class="fa fa-circle message-status" status="{$m.send_status}"></i>{$send_status[$m.send_status]}</nobr></td>
		{/if}



	</tr>
	{/foreach}
	</tbody>
</table>




<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено уведомлений: <b>{$total.count-0}</b>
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
						name="message_history[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $message_history.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

