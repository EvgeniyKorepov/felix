
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$order_limit_rows
	limit_offset=$order_limit_offset
	rows_count=$order_total.count

	assign=page_numbers
}

{$column= $admin_settings_order_table.column}


<div class="col-xs-12" >

<table class="table table-frame table-hover table-bordered">
	<thead>
		<tr>
			{if $column['order.date_add']}<td style="width:180px">Дата создания</td>{/if}
			{if $column['order.id']}<td style="width:80px">ID</td>{/if}
			{if $column['order.order_type.name']}<td>Тип заявки</td>{/if}
			{if $column['order.order_status.name']}<td>Статус</td>{/if}
			{if $column['order.address.name']}<td>Адрес проведения работ</td>{/if}
			{if $column['order.contact_info']}<td>Контактная информация</td>{/if}
			{if $column['order.descr']}<td>Дополнительная информация</td>{/if}
			{if $column['order.worker.name']}<td>Ответственный</td>{/if}
		</tr>
	</thead>
	<tbody>
	{foreach $order as $o}
	<tr>	
		{if $column['order.date_add']}
			<td >
				{$o.date_add|date_format:$i18n.date_format.date} <sup>{$o.date_add|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}

		{if $column['order.id']}
			<td class="td-link"><a order_id="{$o.id}">{$o.id}</a></td>
		{/if}

		{if $column['order.order_type.name']}
			<td>{$o.order_type.name}</td>
		{/if}

		{if $column['order.order_status.name']}
			<td><nobr><i class="fa fa-circle order-status-{$o.order_status_id}"></i>{$o.order_status.name}</nobr></td>
		{/if}

		{if $column['order.address.name']}
			<td>{$o.address.name}</td>
		{/if}

		{if $column['order.contact_info']}
			<td>
				{$o.contact.name}&nbsp;&nbsp;&nbsp;
				{if $o.contact.number}
				{foreach $o.contact.number as $n  name=contact_number}
					{$n.num|replace:' ':'&nbsp;'}{if not $smarty.foreach.contact_number.last}, {/if}
				{/foreach}
				{/if}
			</td>
		{/if}

		{if $column['order.descr']}
			<td>
				{$o.descr}
			</td>
		{/if}

		{if $column['order.worker.name']}
			<td>{$o.worker.name}<i class="comment">{$o.worker.comment}</i></td>
		{/if}

	</tr>
	{/foreach}
	</tbody>
</table>

</div>

{if !$hide_page_control}
<div class="col-xs-12">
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
	<div class="pull-right limit_rows" {if $page_numbers.pages_count <= 1}style="margin-right:15px;"{/if}>
		<div class="form-group" style="padding: 20px 0;">
			<div class="input-group col-xs-12">
				<input type="hidden" name="order_limit_offset" value="{$order_limit_offset}" >
				<span class="input-group-addon" style="background-color: transparent; border: none;">
					<label class="control-label" style="padding-top:0;" >Заявок на странице</label>
				</span>
				<select
					name="order_limit_rows" class="form-control">
					{foreach array(10,20,100,200,500) as $i}
						<option value="{$i}"{if $order_limit_rows == $i}selected{/if}>{if $i}{$i}{else}все заявки{/if}</option>
					{/foreach}
				</select>
			</div>
		</div>
	</div>
</div>
{/if}




