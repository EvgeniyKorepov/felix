
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$invoice_batch.limit_rows
	limit_offset=$invoice_batch.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.invoice_batch.column}

{function name=column_header}
		{if $column[$column_var]}
			<td>
				<a column="{$column_var}">{if $invoice_batch.sort == $column_var}<i class="fa fa-sort-{($invoice_batch.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
				</a>
			</td>
		{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные пакетные обработки платежных документов
</div>


<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 						column_var='invoice_batch.id'}
		{call name=column_header column_name='Дата&nbsp;создания'		column_var='invoice_batch.date_add'}
		{call name=column_header column_name='Тип документа'			column_var='invoice_batch.invoice_type'}
		{call name=column_header column_name='Дата&nbsp;начала'			column_var='invoice_batch.date_start'}
		{call name=column_header column_name='Дата&nbsp;окончания'		column_var='invoice_batch.date_finish'}
		{call name=column_header column_name='Статус&nbsp;обработки'	column_var='invoice_batch.status'}
		{call name=column_header column_name='Сформировано&nbsp;документов'	column_var='invoice_batch.invoice_count'}

		{call name=column_header column_name='Инициатор'				column_var='invoice_batch.initiator'}
		
	</tr>
	</thead>
	<tbody>
	{foreach $invoice_batch as $ib}
	<tr>
		{if $column['invoice_batch.id']}
			<td>{$ib.id}</td>
		{/if}
		{if $column['invoice_batch.date_add']}
			<td>{$ib.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$ib.date_add|date_format:$i18n.date_format.time}</sup>&nbsp;&nbsp;</td>
		{/if}
		{if $column['invoice_batch.invoice_type']}
			<td>{$ib.invoice_type.name}</td>
		{/if}
		{if $column['invoice_batch.date_start']}
			<td>{$ib.date_start|date_format:$i18n.date_format.date}&nbsp;<sup>{$ib.date_start|date_format:$i18n.date_format.time}</sup>&nbsp;&nbsp;</td>
		{/if}
		{if $column['invoice_batch.date_finish']}
			<td>{if $ib.date_finish}{$ib.date_finish|date_format:$i18n.date_format.date}&nbsp;<sup>{$ib.date_finish|date_format:$i18n.date_format.time}</sup>&nbsp;&nbsp;{/if}</td>
		{/if}
		{if $column['invoice_batch.status']}
			<td><nobr><i class="fa fa-circle invoice-batch-status-{$ib.status}"></i>{$invoice_batch_status[$ib.status].name}</nobr></td>
		{/if}
		{if $column['invoice_batch.invoice_count']}
			<td>{$ib.invoice_count}</td>
		{/if}
		{if $column['invoice_batch.initiator']}
		<td>
			{$initiator_type[$ib.initiator_type]}
			{if $ib.initiator_type == 1}
				(&nbsp;{if $ib.admin.name}{$ib.admin.name}{else}{$ib.admin.login}{/if}&nbsp;)
			{/if}
		</td>
		{/if}
	</tr>
	{/foreach}
	</tbody>
</table>




<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено пакетных обработок платежных документов: <b>{$total.count-0}</b>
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
						name="invoice_batch[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $invoice_batch.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

