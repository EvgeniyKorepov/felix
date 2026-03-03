
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$report.limit_rows
	limit_offset=$report.limit_offset
	rows_count=$total_rows_count

	assign=page_numbers
}


{function name=column_header}
		<td>
			<a column="{$column_name}">{if $params.sort == $column_name}<i class="fa fa-sort-{($params.sort_desc)?'asc':'desc'}"></i>{else}<i class="fa fa-sort"></i>{/if}{$column_label}
			</a>
		</td>
{/function}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Данные отчета
</div>

{$calc_row=0}
<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		{foreach $report_columns as $c}
			{if $c.visible == '1'}
				{if $c.calc != ''}{$calc_row=1}{/if}
				{call name=column_header column_label=$c.label column_name=$c.name}
			{/if}
		{/foreach}
	</tr>
	</thead>
	<tbody>
	{foreach $report_data as $d}
	<tr>
		{foreach $report_columns as $c}
			{if $c.visible == '1'}
			<td>
				{$d[$c.name]}
			</td>
			{/if}
		{/foreach}
	</tr>
	{/foreach}
	{if $calc_row == 1}
	<tr>
		{foreach $report_columns as $c}
			{if $c.visible == '1'}
			<td {if $c.calc != ''}style="background-color: #ebfbd9;"{/if}>
				{if $c.calc != ''}
					{if $c.calc == 'sum'}Итого: {/if}
				<b>{$c.calc_result|escape}</b>
				{/if}
			</td>
			{/if}
		{/foreach}
	</tr>
	{/if}
	</tbody>
</table>




<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Всего записей: <b>{$total_rows_count-0}</b>
			</label>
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
			<div class="form-group" style="padding: 20px 0;margin-right: 0;">
				<div class="input-group col-xs-12">
					<span class="input-group-addon" style="background-color: transparent; border: none;">
						<label class="control-label" style="margin-top:2px;" >Записей на странице</label>
					</span>
					<select
						name="report[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $report.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

