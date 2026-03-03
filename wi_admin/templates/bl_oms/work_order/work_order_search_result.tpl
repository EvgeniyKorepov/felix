{include file="common/i18n/i18n.tpl"}

{$count= $work_order|@count}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Найденные заказ-наряды
</div>


<input name="work_order_count" value="{$count}" type="hidden" >
<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>

		<td>Дата создания</td>
		<td>Дата работ</td>
		<td>ID</td>
		<td>Статус</td>
		<td>Тип работ</td>
		<td>Адрес проведения работ</td>
		<td>Ответственный</td>
	</tr>
	</thead>
	<tbody>
	{foreach $work_order as $wo}
		<tr>
			<td width="140px">
				{$wo.date_add|date_format:$i18n.date_format.date} <sup>{$wo.date_add|date_format:$i18n.date_format.time}</sup>	
			</td>
			<td width="140px">
				{$wo.date_start|date_format:$i18n.date_format.date} <sup>{$wo.date_start|date_format:$i18n.date_format.time}</sup>	
			</td>
			<td width="140px" class="td-link"><a work_order_id="{$wo.id}">{$wo.id}</a></td>
			<td><nobr><i class="fa fa-circle work_order-status-{$wo.work_order_status_id}"></i>{$wo.work_order_status.name}</nobr></td>
			<td>{$wo.task_list|replace:"\n":', '}</td>
			<td>{$wo.address.name}<!--a customer_id="{$wo.order.customer_id}" card_link><i class="fa fa-address-card-o"></i></a--></td>
			<td>{$wo.worker.name}<i class="comment">{$wo.worker.comment}</i></td>
		</tr>
	{/foreach}
	</tbody>
<table>


<div class="row" style="margin-bottom:50px">
	<div class="col-sm-12">
		<label class="control-label" style="margin-top:20px;">
		{if $total.count > $count}
			Найдено <b>больше {$count}</b> заказ-нарядов. Уточните параметры поиска.
		{else}
			Найдено заказ-нарядов: <b>{$total.count}</b>. 
		{/if}
		</label>
	</div>
</div>

