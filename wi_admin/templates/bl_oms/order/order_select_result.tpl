{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$order_select.limit_rows
	limit_offset=$order_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.order_select.column}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $order_select.sort == $column_var}<i class="fa fa-sort-{($order_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные заявки
</div>


<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='Дата создания'			column_var='order.date_add'}
		{call name=column_header column_name='ID' 						column_var='order.id'}
		{call name=column_header column_name='Тип заявки'	 			column_var='order.order_type.name'}
		{call name=column_header column_name='Статус'	 				column_var='order.order_status.name'}
		{call name=column_header column_name='Адрес проведения работ' 	column_var='order.address.name'}
		{call name=column_header column_name='Контактная информация' 	column_var='order.contact_info'}
		{call name=column_header column_name='Дополнительная информация' 	column_var='order.descr'}
		{call name=column_header column_name='Постановщик' 				column_var='order.admin.name'}
		{call name=column_header column_name='Ответственный' 			column_var='order.worker.name'}
		{call name=column_header column_name='Откуда узнали о нас' 		column_var='order.order_ad.name'}
	</tr>
	</thead>
	<tbody>
{foreach $order as $o}
	<tr>	
		{if $column['order.date_add']}
			<td width="140px">
				{$o.date_add|date_format:$i18n.date_format.date} <sup>{$o.date_add|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}

		{if $column['order.id']}
			<td width="100px" class="td-link"><a order_id="{$o.id}">{$o.id}</a></td>
		{/if}

		{if $column['order.order_type.name']}
			<td style="width: 200px">{$o.order_type.name}</td>
		{/if}

		{if $column['order.order_status.name']}
			<td><nobr><i class="fa fa-circle order-status-{$o.order_status_id}"></i>{$o.order_status.name}</nobr></td>
		{/if}

		{if $column['order.address.name']}
			<td style="width: 800px">
				{if $o.building.connected != ''}<i class="fa fa-circle building-connected-{$o.building.connected}"></i>{/if}{$o.address.name}{if $o.address.comment} <i class="comment">{$o.address.comment}</i>{/if}
				{if $o.customer_id}
				<a customer_id="{$o.customer_id}" card_link><i class="fa fa-address-card-o"></i></a>
				{/if}
			</td>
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
			<td width="20%">
				{$o.descr}
			</td>
		{/if}

		{if $column['order.admin.name']}
			<td>{$o.admin.name}{if $o.admin.name == ''}{$o.admin.login}{/if}<i class="comment">{$o.admin.comment}</i></td>
		{/if}
		{if $column['order.worker.name']}
			<td>{$o.worker.name}<i class="comment">{$o.worker.comment}</i></td>
		{/if}
		{if $column['order.order_ad.name']}
			<td>{$o.order_ad.name}{if $o.order_ad.id == -1 && $o.order_ad_descr} : {$o.order_ad_descr}{/if}</td>
		{/if}

	</tr>
{/foreach}
	</tbody>
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано заявок: <b>{$total.count}</b></label>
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
						<label class="control-label" style="margin-top:2px;" >Заявок на странице</label>
					</span>
					<select
						name="order_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $order_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все заявки{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

