{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$inv_item_select.limit_rows
	limit_offset=$inv_item_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.inv_item_select.column}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $inv_item_select.sort == $column_var}<i class="fa fa-sort-{($inv_item_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные ТМЦ
</div>


<table name="inv_item_table" class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 					column_var='inv_item.id'}
		{call name=column_header column_name='Тип ТМЦ'	 			column_var='inv_item.inv_item_type.name'}
		{call name=column_header column_name='Серийный номер'	 	column_var='inv_item.sn_list'}
		{call name=column_header column_name='Размещение'	 		column_var='inv_item.location'}
		{call name=column_header column_name='Дата размещения'		column_var='inv_item.date_last_movement'}
		{call name=column_header column_name='Дата поступления'		column_var='inv_item.date_incoming'}
		{call name=column_header column_name='Доп. информация'		column_var='inv_item.info'}
		{call name=column_header column_name='Кол-во'				column_var='inv_item.quantity'}
		{call name=column_header column_name='Платеж'				column_var='inv_item.payment'}
	</tr>
	</thead>
	<tbody>
{foreach $inv_item as $i}
	<tr>	
		{if $column['inv_item.id']}
			<td width="80px" class="td-link"><a inv_item_id="{$i.id}">{$i.id}</a></td>
		{/if}

		{if $column['inv_item.inv_item_type.name']}
			<td style="width: 200px;"><nobr>{$i.inv_item_type.name}</nobr>{*if $i.inv_item_type.comment}<i class="comment">{$i.inv_item_type.comment}</i>{/if*}</td>
		{/if}

		{if $column['inv_item.sn_list']}
			<td style="width: 200px; white-space: nowrap;">
			{if $i.sn_list != ''}
				{$sn_list="\n"|explode:$i.sn_list}
				{$first=1}
				{foreach $sn_list as $e}{$sn="|"|explode:$e}{if !$first}, {/if}{if $sn_type[$sn[0]].short_name}{$sn_type[$sn[0]].short_name}: {/if}{$sn[1]}{$first= 0}{/foreach}
			{/if}
			</td>
		{/if}

		{if $column['inv_item.location']}
			<td class="location_type_{$i.location_type}" style="min-width: 200px;">{$location_type[$i.location_type].name}{if $i.location_type != -1}: {/if}
			{$i.location.name}{if $i.location.comment && $i.location_type != 11}<i class="comment">{$i.location.comment}</i>{/if}
			{if $i.location_type == 12} {* абонент *}
				{if $i.location_id}
				<a customer_id="{$i.location_id}" card_link><i class="fa fa-address-card-o"></i></a>
				{/if}
			{/if}
			</td>
		{/if}

		{if $column['inv_item.date_last_movement']}
			<td style="width: 160px;">{if $i.date_last_movement}{$i.date_last_movement|date_format:$i18n.date_format.date}{/if}</td>
		{/if}
		
		{if $column['inv_item.date_incoming']}
			<td style="width: 160px;">{if $i.date_incoming}{$i.date_incoming|date_format:$i18n.date_format.date}{/if}</td>
		{/if}

		{if $column['inv_item.info']}
			<td>{$i.info|escape|nl2br}</td>
		{/if}

		{if $column['inv_item.quantity']}
			<td style="width: 50px;">{$i.quantity} {$i.inv_item_type.unit}</td>
		{/if}

		{if $column['inv_item.payment']}
			<td style="width: 100px;">{if $i.payment.id}{$i.payment.sum} {$currency[$i.payment.currency].sign}{/if}</td>
		{/if}

	</tr>
{/foreach}
	</tbody>
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано ТМЦ: <b>{$total.count}</b></label>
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
						<label class="control-label" style="margin-top:2px;" >ТМЦ на странице</label>
					</span>
					<select
						name="inv_item_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $inv_item_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все ТМЦ{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

