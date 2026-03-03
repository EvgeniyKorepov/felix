
{include file="common/i18n/i18n.tpl"}
{include file="service_phone/service_params/i18n.tpl"}

{get_page_numbers
	limit_rows=$session_history.limit_rows
	limit_offset=$session_history.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные телефонные соединения
</div>


<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;">
	<thead>
	<tr>
		<td>Время начала соединения</td>
		<td>Вызывающий абонент</td>
		<td>Вызываемый абонент</td>
		<td>Направление</td>
		<td>Тарифная зона</td>
		<td>Длительность</td>
		<td>Стоимость</td>
		<td>Таблица тарификации</td>
		<td>Статус</td>
	</tr>
	</thead>
	<tbody>
	{foreach $session as $s}
	<tr>
		<td>
			{$s.start_time|date_format:$i18n.date_format.date}&nbsp;<sup>{$s.start_time|date_format:$i18n.date_format.time}</sup>
		</td>
		<td>
			{$s.a_number}
		</td>
		<td>
			{$s.b_number}
		</td>
		<td>
			{$s.direction.name}
		</td>
		<td>
			{$s.zone.name}{if $s.zone.comment}<i class="comment">{$s.zone.comment}</i>{/if}
		</td>
		<td>
			{call name=print_duration duration=$s.duration}
		</td>
		<td>
			{$s.sum|round:2} {$currency[$s.currency].short_name}
		</td>
		<td>
			{$s.pricelist.name}{if $s.pricelist.comment}<i class="comment">{$s.pricelist.comment}</i>{/if}
		</td>
		<td {if $s.status < 0}class="error"{/if}>
			{$session_status[$s.status]}
		</td>
	</tr>
	{/foreach}
	</tbody>
</table>


<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено соединений: <b>{$total.count}</b>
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
						name="session_history[limit_rows]" class="form-control">
						{foreach array(10,20,100,200,500) as $i}
							<option value="{$i}"{if $session_history.limit_rows == $i}selected{/if}>{if $i}{$i}{else}все записи{/if}</option>
						{/foreach}
					</select>
				</div>
			</div>
		</div>
	</div>
</div>

