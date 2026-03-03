{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$inv_movement_select.limit_rows
	limit_offset=$inv_movement_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.inv_movement_select.column}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $inv_movement_select.sort == $column_var}<i class="fa fa-sort-{($inv_movement_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные перемещения ТМЦ
</div>


<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID' 					column_var='inv_movement.id'}
		{call name=column_header column_name='Дата перемещения'		column_var='inv_movement.date_add'}
		{call name=column_header column_name='Перемещенные ТМЦ'		column_var='inv_movement.inv_item_list'}
		{call name=column_header column_name='Откуда'				column_var='inv_movement.src_location'}
		{call name=column_header column_name='Куда'					column_var='inv_movement.dst_location'}
		{call name=column_header column_name='Документ(ы)'			column_var='inv_movement.inv_document_list'}
		{call name=column_header column_name='Доп. информация'		column_var='inv_movement.info'}
		{call name=column_header column_name='Инициатор'			column_var='inv_movement.worker'}
	</tr>
	</thead>
	<tbody>
{foreach $inv_movement as $m}
	<tr>	
		{if $column['inv_movement.id']}
			<td width="0" style="min-width: 80px" class="td-link"><a inv_movement_id="{$m.id}">{$m.id}</a></td>
		{/if}

		{if $column['inv_movement.date_add']}
			<td width="0">{$m.date_add|date_format:$i18n.date_format.date}</td>
		{/if}

		{if $column['inv_movement.inv_item_list']}
			<td width="0">{$m.inv_item_list|replace:"|":": <b>"|replace:"\n":"</b><br>"|replace:": <b>1 шт":"<b>"|replace:" ":"&nbsp;"|replace:"-":"&#8209;"}</b></td>
		{/if}

		{if $column['inv_movement.src_location']}
			<td class="location_type_{$m.src_location_type}" width="50%">
			{if $m.src_location_type == 0}
				Новое поступление ТМЦ
			{else}
				{$location_type[$m.src_location_type].name}{if $m.src_location_id && $m.src_location_type != -1}: {/if}
				{$m.src_location.name}{*<i class="comment">{$m.src_location.comment}</i>*}
				{if $m.src_location_type == 12} {* абонент *}
					{if $m.src_location_id}
					<a customer_id="{$m.src_location_id}" card_link><i class="fa fa-address-card-o"></i></a>
					{/if}
				{/if}
			{/if}
			</td>
		{/if}

		{if $column['inv_movement.dst_location']}
			<td class="location_type_{$m.dst_location_type}" width="50%">{$location_type[$m.dst_location_type].name}{if $m.dst_location_id && $m.dst_location_type != -1}: {/if}
			{$m.dst_location.name}{*<i class="comment">{$m.dst_location.comment}</i>*}
			{if $m.dst_location_type == 12} {* абонент *}
				{if $m.dst_location_id}
				<a customer_id="{$m.dst_location_id}" card_link><i class="fa fa-address-card-o"></i></a>
				{/if}
			{/if}
			</td>
		{/if}

		{if $column['inv_movement.inv_document_list']}
			<td width="0" style="min-width: 200px">{$m.inv_document_list|replace:"|":" № "|replace:"\n":", "}</td>
		{/if}

		{if $column['inv_movement.info']}
			<td width="0" style="min-width: 200px">{$m.info}</td>
		{/if}

		{if $column['inv_movement.worker']}
			<td width="0" style="min-width: 200px">{$m.worker.name}</td>
		{/if}


	</tr>
{/foreach}
	</tbody>
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано перемещений ТМЦ: <b>{$total.count}</b></label>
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
		<div class="pull-right limit_rows" >
			<div class="form-group" style="padding: 20px 0;">
				<div class="input-group col-xs-12">
					<span class="input-group-addon" style="background-color: transparent; border: none;">
						<label class="control-label" style="margin-top:2px;" >перемещений ТМЦ на странице</label>
					</span>
					<select
						name="inv_movement_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $inv_movement_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все перемещения ТМЦ{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

