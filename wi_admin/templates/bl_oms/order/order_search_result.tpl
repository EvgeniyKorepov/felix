{include file="common/i18n/i18n.tpl"}

{$count= $order|@count}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Найденные заявки
</div>


<input name="order_count" value="{$count}" type="hidden" >
<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		<td>Дата создания</td>
		<td>ID</td>
		<td>Тип заявки</td>
		<td>Статус</td>
		<td>Адрес проведения работ</td>
		<td>Контактная информация</td>
		<td>Ответственный</td>
	</tr>
	</thead>
	<tbody>
	{foreach $order as $o}
		<tr>
			<td width="140px">
				{$o.date_add|date_format:$i18n.date_format.date} <sup>{$o.date_add|date_format:$i18n.date_format.time}</sup>	
			</td>
			<td width="140px" class="td-link"><a order_id="{$o.id}">{$o.id}</a></td>
			<td>{$o.order_type.name}</td>
			<td><nobr><i class="fa fa-circle order-status-{$o.order_status_id}"></i>{$o.order_status.name}</nobr></td>
			<td>
				<i class="fa fa-circle building-connected-{$o.building.connected}"></i>{$o.address.name}{if $o.address.comment} <i class="comment">{$o.address.comment}</i>{/if}
				{if $o.customer_id}
				<a customer_id="{$o.customer_id}" card_link><i class="fa fa-address-card-o"></i></a>
				{/if}
			</td>
			<td>
				{$o.contact.name}&nbsp;&nbsp;&nbsp;
				{if $o.contact.number}
				{foreach $o.contact.number as $n  name=contact_number}
					{$n.num|replace:' ':'&nbsp;'}{if not $smarty.foreach.contact_number.last}, {/if}
				{/foreach}
				{/if}
			</td>
			<td>{$o.worker.name}<i class="comment">{$o.worker.comment}</i></td>
		</tr>
	{/foreach}
	</tbody>
<table>


<div class="row" style="margin-bottom:50px">
	<div class="col-sm-12">
		<label class="control-label" style="margin-top:20px;">
		{if $total.count > $count}
			Найдено <b>больше {$count}</b> заявок. Уточните параметры поиска.
		{else}
			Найдено заявок: <b>{$total.count}</b>. 
		{/if}
		</label>
	</div>
</div>

