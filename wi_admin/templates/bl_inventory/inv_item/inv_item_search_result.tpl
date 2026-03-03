{include file="common/i18n/i18n.tpl"}

{$count= $inv_item|@count}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Найденные ТМЦ
</div>


<input name="inv_item_count" value="{$count}" type="hidden" >
<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		<td>ID</td>
		<td>Тип ТМЦ</td>
		<td>Серийный номер</td>
		<td>Размещение</td>
		<td>Дата размещения</td>
		<td>Дата поступления</td>
		<td>Доп. информация</td>
		<td>Кол-во</td>
		<td>Платеж</td>
	</tr>
	</thead>
	<tbody>
{foreach $inv_item as $i}
	<tr>	
		<td width="80px" class="td-link"><a inv_item_id="{$i.id}">{$i.id}</a></td>
		<td style="width: 200px;">
			<nobr>{$i.inv_item_type.name}</nobr>{*if $i.inv_item_type.comment}<i class="comment">{$i.inv_item_type.comment}</i>{/if*}
		</td>
		<td style="width: 200px; white-space: nowrap;">
		{if $i.sn_list != ''}
			{$sn_list="\n"|explode:$i.sn_list}
			{$first=1}
			{foreach $sn_list as $e}{$sn="|"|explode:$e}{if !$first}, {/if}{if $sn_type[$sn[0]].short_name}{$sn_type[$sn[0]].short_name}: {/if}{$sn[1]}{$first= 0}{/foreach}
		{/if}
		</td>
		<td class="location_type_{$i.location_type}" style="min-width: 200px;">{$location_type[$i.location_type].name}{if $i.location_type != -1}: {/if}
		{$i.location.name}{if $i.location.comment && $i.location_type != 11}<i class="comment">{$i.location.comment}</i>{/if}
		{if $i.location_type == 12} {* абонент *}
			{if $i.location_id}
			<a customer_id="{$i.location_id}" card_link><i class="fa fa-address-card-o"></i></a>
			{/if}
		{/if}
		</td>
		<td style="width: 160px;">{if $i.date_last_movement}{$i.date_last_movement|date_format:$i18n.date_format.date}{/if}</td>
		<td style="width: 160px;">{if $i.date_incoming}{$i.date_incoming|date_format:$i18n.date_format.date}{/if}</td>
		<td>{$i.info}</td>
		<td style="width: 50px;">{$i.quantity} {$i.inv_item_type.unit}</td>
		<td style="width: 100px;">{if $i.payment.id}{$i.payment.sum} {$currency[$i.payment.currency].sign}{/if}</td>
	</tr>
{/foreach}
	</tbody>
<table>


<div class="row" style="margin-bottom:50px">
	<div class="col-sm-12">
		<label class="control-label" style="margin-top:20px;">
		{if $total.count > $count}
			Найдено <b>больше {$count}</b> ТМЦ. Уточните параметры поиска.
		{else}
			Найдено ТМЦ: <b>{$total.count}</b>. 
		{/if}
		</label>
	</div>
</div>

