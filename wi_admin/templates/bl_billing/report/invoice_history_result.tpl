
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$invoice_history.limit_rows
	limit_offset=$invoice_history.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.invoice_history.column}

{function name=column_header}
		{if $column[$column_var]}
			<td>
				<a column="{$column_var}">{if $invoice_history.sort == $column_var}<i class="fa fa-sort-{($invoice_history.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
				</a>
			</td>
		{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные платежные документы
</div>


<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 						column_var='invoice.id'}
		{call name=column_header column_name='Время&nbsp;создания'		column_var='invoice.date_add'}
		{call name=column_header column_name='Дата&nbsp;документа'		column_var='invoice.invoice_date'}
		{call name=column_header column_name='Тип документа'			column_var='invoice.invoice_type'}
		{call name=column_header column_name='Договор'					column_var='invoice.contract.num'}
		{call name=column_header column_name='Лицевой счет'				column_var='invoice.personal_account.num'}
		{call name=column_header column_name='Учетная запись'			column_var='invoice.account.name'}
		{call name=column_header column_name='Адрес подключения'		column_var='invoice.address.name'}
		{call name=column_header column_name='Расчетный период'			column_var='invoice.period'}

		{call name=column_header column_name='Сумма'					column_var='invoice.sum'}
		{call name=column_header column_name='ID&nbsp;обработки'		column_var='invoice.invoice_batch_id'}
		{call name=column_header column_name='Инициатор'				column_var='invoice.initiator'}
		
	</tr>
	</thead>
	<tbody>
	{foreach $invoice as $i}
	<tr>
		{if $column['invoice.id']}
			<td>{$i.id}</td>
		{/if}
		{*if $column['invoice.num']}
			<td>{$i.num}</td>
		{/if*}
		{if $column['invoice.date_add']}
			<td>{$i.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$i.date_add|date_format:$i18n.date_format.time}</sup>&nbsp;&nbsp;</td>
		{/if}
		{if $column['invoice.invoice_date']}
			<td>{$i.invoice_date|date_format:$i18n.date_format.date}</td>
		{/if}
		{if $column['invoice.invoice_type']}
			<td><span class="invoice-info-link" invoice_id="{$i.id}">{$i.invoice_type.name}</span><a class="invoice-print-link" invoice_id="{$i.id}"><i class="fa fa-download"></i></a></td>
		{/if}
		{if $column['invoice.contract.num']}
			<td>{$i.contract.num}</td>
		{/if}
		{if $column['invoice.personal_account.num']}
			<td><a class="select_result" customer_id="{$i.contract.customer_id}">{$i.personal_account.num}</a></td>
		{/if}
		{if $column['invoice.account.name']}
			<td>
				{if $i.account.name}
					{$i.account.name}
				{else if $i.account.account_type}
					{$account_type[$i.account.account_type].name}
				{else}ID: {$i.account.id}
				{/if}
				{if $i.account.comment}
					<i class="comment">{$i.account.comment}</i>
				{/if}
			</td>
		{/if}
		{if $column['invoice.address.name']}
			<td>
				{$i.address.name}
			</td>
		{/if}
		{if $column['invoice.period']}
			<td>{$i.period_start|date_format:$i18n.date_format.date}&nbsp;<sup>{$i.period_start|date_format:$i18n.date_format.time}</sup>&nbsp;&nbsp;-&nbsp;&nbsp;{$i.period_finish|date_format:$i18n.date_format.date}&nbsp;<sup>{$i.period_finish|date_format:$i18n.date_format.time}</sup></td>
		{/if}
		{if $column['invoice.sum']}
			<td>{$i.sum|round:2}&nbsp;{$currency[$i.currency].short_name}</td>
		{/if}
		{if $column['invoice.invoice_batch_id']}
			<td>{if $i.invoice_batch_id}{$i.invoice_batch_id}{/if}</td>
		{/if}
		{if $column['invoice.initiator']}
		<td>
			{$initiator_type[$i.initiator_type]}
			{if $i.initiator_type == 1}
				(&nbsp;{if $i.admin.name}{$i.admin.name}{else}{$i.admin.login}{/if}&nbsp;)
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
				Найдено платежных документов: <b>{$total.count-0}</b>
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
						name="invoice_history[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $invoice_history.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

