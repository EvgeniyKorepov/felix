
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$invoice_limit_rows
	limit_offset=$invoice_limit_offset
	rows_count=$invoice_total.count

	assign=page_numbers
}

{$column= $admin_settings_invoice_table.column}


<div class="col-xs-12" >

<table class="table table-frame table-hover table-bordered">
	<thead>
		<tr>
			{if $column['invoice.id']}<td style="width:80px">ID</td>{/if}
			{*if $column['invoice.num']}<td style="width:80px">Номер</td>{/if*}
			{if $column['invoice.date_add']}<td style="width:130px">Время&nbsp;создания</td>{/if}
			{if $column['invoice.invoice_date']}<td style="width:130px">Дата&nbsp;документа</td>{/if}
			{if $column['invoice.invoice_type']}<td>Тип документа</td>{/if}
			{if $column['invoice.contract.num']}<td>Договор</td>{/if}
			{if $column['invoice.personal_account.num']}<td>Лицевой счет</td>{/if}
			{if $column['invoice.account.name']}<td>Учетная запись</td>{/if}
			{if $column['invoice.address.name']}<td>Адрес подключения</td>{/if}
			{if $column['invoice.period']}<td>Расчетный период</td>{/if}
			{if $column['invoice.sum']}<td>Сумма</td>{/if}
			{if $column['invoice.initiator']}<td>Инициатор</td>{/if}
			{if $column['invoice.del']}<td style="width:28px;"></td>{/if}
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
			<td>{$i.personal_account.num}</td>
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
		{if $column['invoice.initiator']}
		<td>
			{$initiator_type[$i.initiator_type]}
			{if $i.initiator_type == 1}
				(&nbsp;{if $i.admin.name}{$i.admin.name}{else}{$i.admin.login}{/if}&nbsp;)
			{/if}
		</td>
		{/if}
		{if $column['invoice.del']}
		<td>
			<a name="del_invoice" invoice_id="{$i.id}" class="pull-right" confirm="Вы действительно хотите удалить выбранный платежный документ ?"><i class="fa fa-remove"></i></a>
		</td>
		{/if}
	</tr>
	{/foreach}
	</tbody>
</table>

</div>


<div class="col-xs-12">

	{if $page_numbers && $page_numbers.pages_count > 1}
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
	<div class="pull-right limit_rows" {if $page_numbers && $page_numbers.pages_count <= 1}style="margin-right:15px;"{/if}>

		<div class="form-group" style="padding: 20px 0;">			
			<div class="input-group col-xs-12">
				<input type="hidden" name="invoice_limit_offset" value="{$invoice_limit_offset}" >
				<span class="input-group-addon" style="background-color: transparent; border: none;">
					<label class="control-label" style="padding-top:0;" >Платежных документов на странице</label>
				</span>				
				<select	name="invoice_limit_rows" class="form-control">
					{foreach array(10,20,100,200,500) as $i}
						<option value="{$i}" {if $invoice_limit_rows == $i} selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
					{/foreach}
				</select>
			</div>
		</div>

	</div>
</div>





