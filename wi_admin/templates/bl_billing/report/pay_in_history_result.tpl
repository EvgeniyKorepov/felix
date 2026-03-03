
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$pay_in_history.limit_rows
	limit_offset=$pay_in_history.limit_offset
	rows_count=$total.pay_in.count

	assign=page_numbers
}

{$column= $admin_settings.pay_in_history.column}

{function name=column_header}
		{if $column[$column_var]}
			<td>
				<a column="{$column_var}">{if $pay_in_history.sort == $column_var}<i class="fa fa-sort-{($pay_in_history.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
				</a>
			</td>
		{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные пополнения лицевых счетов
</div>


<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 						column_var='payment.id'}
		{call name=column_header column_name='Дата/Время'				column_var='payment.date_add'}
		{call name=column_header column_name='Сумма платежа'			column_var='payment.sum'}
		{call name=column_header column_name='Тип платежа'				column_var='payment.payment_type'}
		{call name=column_header column_name='Абонент'					column_var='payment.customer_name'}
		{call name=column_header column_name='Лицевой счет'				column_var='payment.personal_account'}
		{call name=column_header column_name='Инициатор платежа'		column_var='payment.initiator'}
		{call name=column_header column_name='Основная группа'			column_var='payment.customer_group'}
		{call name=column_header column_name='Адрес абонента'			column_var='payment.address_name'}
		{call name=column_header column_name='Фискальный чек'			column_var='payment.receipt_status'}
	</tr>
	</thead>
	<tbody>
	{foreach $payment as $p}
	<tr>
		{if $column['payment.id']}
		<td>
			{$p.id}
		</td>
		{/if}
		{if $column['payment.date_add']}
		<td>
			{$p.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$p.date_add|date_format:$i18n.date_format.time}</sup>
		</td>
		{/if}
		{if $column['payment.sum']}
		<td>
			{$p.sum|round:2} {$currency[$p.personal_account.currency].short_name}
		</td>
		{/if}
		{if $column['payment.payment_type']}
		<td>
			<a name="ext_payment" payment_id="{$p.id}"><i class="fa fa-info-circle" style="margin-right:8px"></i>
			{$p.payment_type.name}
			</a>
			{if $p.comment}
				<i class="comment">{$p.comment}</i>
			{/if}
		</td>
		{/if}
		{if $column['payment.customer_name']}
		<td>
			<a class="select_result" customer_id="{$p.customer.id}">{if !empty($p.customer.name)}{$p.customer.name}{else}ID: {$p.customer.id}{/if}</a>
		</td>
		{/if}
		{if $column['payment.personal_account']}
		<td>
			{$p.personal_account.num}
			{if $p.personal_account.comment}
				<i class="comment">{$p.personal_account.comment}</i>
			{/if}
		</td>
		{/if}
		{if $column['payment.initiator']}
		<td>
			{$initiator_type[$p.initiator_type]}
			{if $p.initiator_type == 1}
				 ( {if $p.admin.name}{$p.admin.name}{else}{$p.admin.login}{/if} )
			{/if}
		</td>
		{/if}
		{if $column['payment.customer_group']}
		<td>
			{$customer_group[$p.customer.customer_group_id].name|escape}
		</td>
		{/if}
		{if $column['payment.address_name']}
		<td>
			{$p.address.name|escape}
		</td>
		{/if}
		{if $column['payment.receipt_status']}
		<td>
			{if $p.receipt_status}
				{$receipt_status[$p.receipt_status].name}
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
				Найдено платежей: <b>{$total.pay_in.count-0}</b>,
			</label>
	
			<label class="control-label">Общая сумма:
				<b>{$total.pay_in.sum|round:2}</b> {$currency[$total.currency].short_name}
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
						name="pay_in_history[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $pay_in_history.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

