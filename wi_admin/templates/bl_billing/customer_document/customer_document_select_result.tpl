
{include file="common/i18n/i18n.tpl"}

{if !$customer_document}{$customer_document= []}{/if}

{get_page_numbers
	limit_rows=$customer_document_select.limit_rows
	limit_offset=$customer_document_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.column}

{function name=column_header}
		{if $column[$column_var]}
			<td {if $column_var == 'customer_document.id'}style="width:80px"{/if}>
				<a column="{$column_var}">{if $customer_document_select.sort == $column_var}<i class="fa fa-sort-{($customer_document_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
				</a>
			</td>
		{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные документы
</div>

<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
		<tr>
			{call name=column_header column_name='ID' 						column_var='customer_document.id'}
			{call name=column_header column_name='Дата добавления'			column_var='customer_document.date_add'}
			{call name=column_header column_name='Тип документа'			column_var='customer_document.customer_document_type'}
			{call name=column_header column_name='Номер документа'			column_var='customer_document.num'}
			{call name=column_header column_name='Абонент' 					column_var='customer_document.customer_name'}
			{call name=column_header column_name='Добавил'					column_var='customer_document.added_by'}
			{call name=column_header column_name='Доп. информация' 			column_var='customer_document.comment'}
			{call name=column_header column_name='Автоматическая проверка'	column_var='customer_document.autocheck_status'}
			{call name=column_header column_name='Статус'					column_var='customer_document.customer_document_status'}
		</tr>
	</thead>
	<tbody>
	{foreach $customer_document as $cd}
	<tr>	
		{if $column['customer_document.id']}
			<td>{$cd.id}</td>
		{/if}

		{if $column['customer_document.date_add']}
			<td >
				{$cd.date_add|date_format:$i18n.date_format.date} <sup>{$cd.date_add|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}

		{if $column['customer_document.customer_document_type']}
			<td>{$customer_document_type[$cd.customer_document_type].name|escape}</td>
		{/if}
		
		{if $column['customer_document.num']}
			<td customer_document_id="{$cd.id}">
				{$cd.num}
			</td>
		{/if}

		{if $column['customer_document.customer_name']}		
			<td>{$cd.customer.name|escape}<a customer_id="{$cd.customer_id}" card_link><i class="fa fa-address-card-o"></i></a></td>
		{/if}

		{if $column['customer_document.added_by']}
			<td>
				{if $cd.added_by_customer != 0}Абонент{else}Администратор{/if}
			</td>
		{/if}

		{if $column['customer_document.comment']}
			<td>
				{$cd.comment|escape}
			</td>
		{/if}

		{if $column['customer_document.autocheck_status']}
			<td><nobr><i class="fa fa-circle" customer_document-autocheck-status="{$cd.autocheck_status}"></i>{$autocheck_status[$cd.autocheck_status].name}</nobr></td>
		{/if}
		
		{if $column['customer_document.customer_document_status']}
			<td><nobr><i class="fa fa-circle customer_document-status-{$cd.customer_document_status}"></i>{$customer_document_status[$cd.customer_document_status]}<a customer_document_id="{$cd.id}" class="edit_customer_document_link"><i class="fa fa-pencil"></i></a></nobr></td>
		{/if}


	</tr>
	{/foreach}
	</tbody>
</table>




<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено документов: <b>{$total.count-0}</b>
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
						name="customer_document_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $customer_document_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

