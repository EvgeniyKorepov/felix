
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$operation_history.limit_rows
	limit_offset=$operation_history.limit_offset
	rows_count=$total.count

	assign=page_numbers
}


<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		<td>ID</td>
		<td>Дата/Время</td>
		<td>Модуль</td>
		<td>Объект</td>
		<td>Операция</td>
		<td>Инициатор</td>
	</tr>
	</thead>
	<tbody>
	{foreach $operation as $o}
	<tr>
		<td>
			{$o.id}
		</td>
		<td>
			{$o.date_add|date_format:$i18n.date_format.date}&nbsp;<sup>{$o.date_add|date_format:$i18n.date_format.time}</sup>
		</td>
		<td>
			{$o.module_name|upper}
		</td>
		<td>{if !$disable_object_history}
			<a 	
				object_id="{$o.object_id}"
				object_type="{$o.object_type}"
				module_name="{$o.module_name}"
				object_type_name="{$o.object_type_name}"
				class="{if !$o.object_id}disabled{/if}">
				<i class="fa fa-history" style="margin-right:8px;"></i></a>{/if}{if $o.object_type_name}{$o.object_type_name}{else}{$o.object_type}{/if}{if $o.object_id} ( id: {$o.object_id} ){/if}
		</td>
		<td>
			<a operation_id="{$o.id}"><i class="fa fa-list-alt" style="margin-right:8px;"></i></a>{if $o.title}{$o.title}{else}{$o.cmd_name}{/if}
		</td>
		<td>
			{$initiator_type[$o.initiator_type]}
			{if $o.initiator_type == 1}
				( {if $o.admin.name}{$o.admin.name}{else}{$o.admin.login}{/if} )
			{else if $o.initiator_type == 2}
				( id: {$o.initiator_id} )
			{/if}
		</td>
	</tr>
	{/foreach}
	</tbody>
</table>


<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
		<label class="control-label" style="margin-right:20px;">
			Найдено операций: <b>{$total.count-0}</b>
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
			<div class="form-group" style="padding: 20px 0;">
				<div class="input-group col-xs-12">
					<span class="input-group-addon" style="background-color: transparent; border: none;">
						<label class="control-label" style="margin-top:2px;" >Записей на странице</label>
					</span>
					<select
						name="operation_history[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $operation_history.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

