{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$mountpoint_select.limit_rows
	limit_offset=$mountpoint_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= ['address.id' => 1, 'address.address_type' => 1, 'address.number' => 1, 'address.name' => 1]}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $mountpoint_select.sort == $column_var}<i class="fa fa-sort-{($mountpoint_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные точки монтажа оборудования
</div>


<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='ID'	 					column_var='address.id'}
		{call name=column_header column_name='Тип'	 					column_var='address.address_type'}
		{call name=column_header column_name='Номер'	 				column_var='address.number'}
		{call name=column_header column_name='Адрес точки монтажа оборудования' 	column_var='address.name'}
	</tr>
	</thead>
	<tbody>
{foreach $address as $a}
	<tr>	
		{if $column['address.id']}
			<td>
				{$a.id}
			</td>
		{/if}
		{if $column['address.address_type']}
			<td>
				{$address_type[$a.address_type].name}
			</td>
		{/if}
		{if $column['address.number']}
			<td class="td-link">
				<a address_id="{$a.id}">{$a.number}</a>
			</td>
		{/if}
		{if $column['address.name']}
			<td>
				{$a.name}
				{if $module['bl_inventory']}<a class="gray-link select-link" address_id="{$a.id}" ><i class="fa fa-server"></i></a>{/if}
			</td>
		{/if}

	</tr>
{/foreach}
	</tbody>
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано точек монтажа оборудования: <b>{$total.count}</b></label>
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
						<label class="control-label" style="margin-top:2px;" >Точек монтажа на странице</label>
					</span>
					<select
						name="mountpoint_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $mountpoint_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все точки монтажа оборудования{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

