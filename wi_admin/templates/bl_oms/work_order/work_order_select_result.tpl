{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$work_order_select.limit_rows
	limit_offset=$work_order_select.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

{$column= $admin_settings.work_order_select.column}

{function name=column_header}
	{if $column[$column_var]}
		<td>
			<a column="{$column_var}">{if $work_order_select.sort == $column_var}<i class="fa fa-sort-{($work_order_select.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_name}
			</a>
		</td>
	{/if}
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные заказ-наряды
</div>


<table class="table table-bordered table-striped table-sortable table-hover" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{call name=column_header column_name='Дата создания'			column_var='work_order.date_add'}
		{call name=column_header column_name='Дата работ'				column_var='work_order.date_start'}
		{call name=column_header column_name='ID' 						column_var='work_order.id'}
		{call name=column_header column_name='Статус'	 				column_var='work_order.work_order_status.name'}
		{call name=column_header column_name='Тип работ' 				column_var='work_order.task_list'}
		{call name=column_header column_name='Адрес проведения работ' 	column_var='work_order.address.name'}
		{call name=column_header column_name='Отчет' 					column_var='work_order.report'}
		{call name=column_header column_name='Расходные материалы'		column_var='work_order.material_list'}
		{call name=column_header column_name='Ответственный' 			column_var='work_order.worker.name'}
	</tr>
	</thead>
{foreach $work_order as $wo}
	<tr>	
		{if $column['work_order.date_add']}
			<td width="140px">
				{$wo.date_add|date_format:$i18n.date_format.date} <sup>{$wo.date_add|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}
		{if $column['work_order.date_start']}
			<td width="140px">
				{$wo.date_start|date_format:$i18n.date_format.date} <sup>{$wo.date_start|date_format:$i18n.date_format.time}</sup>	
			</td>
		{/if}

		{if $column['work_order.id']}
			<td width="100px" class="td-link"><a work_order_id="{$wo.id}"><nobr>{$wo.id}</nobr></a></td>
		{/if}

		{if $column['work_order.work_order_status.name']}
			<td><nobr><i class="fa fa-circle work_order-status-{$wo.work_order_status_id}"></i>{$wo.work_order_status.name}</nobr></td>
		{/if}

		{if $column['work_order.task_list']}
			<td width="20%">{$wo.task_list|replace:"\n":', '}</td>
		{/if}

		{if $column['work_order.address.name']}
			<td>{if $wo.building.connected != ''}<i class="fa fa-circle building-connected-{$wo.building.connected}"></i>{/if}{$wo.address.name}</td>
		{/if}

		{if $column['work_order.report']}
			<td>{$wo.report}</td>
		{/if}

		{if $column['work_order.material_list']}
			<td>{$wo.material_list|replace:"\n":', '}</td>
		{/if}

		{if $column['work_order.worker.name']}
			<td>{$wo.worker.name}<i class="comment">{$wo.worker.comment}</i></td>
		{/if}

	</tr>
{/foreach}
</table>

<div class="row">
	<div class="col-sm-3">
		<label class="control-label" style="margin-top:20px;">Выбрано заказ-нарядов: <b>{$total.count}</b></label>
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
						<label class="control-label" style="margin-top:2px;" >Заказ-нарядов на странице</label>
					</span>
					<select
						name="work_order_select[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $work_order_select.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

