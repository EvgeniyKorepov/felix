
{include file="common/i18n/i18n.tpl"}

{get_page_numbers
	limit_rows=$report.limit_rows
	limit_offset=$report.limit_offset
	rows_count=$total.count

	assign=page_numbers
}

<div
	style="font-size:13px;border-bottom:1px solid #d7d7d7; color: #b0b0b0;"
>Выбранные сессии
</div>


<table class="table table-bordered table-striped table-sortable" style="margin-bottom:0; margin-top:30px;"
	   confirm="Закрыть выбранную сессию ?"
	   >
	<thead>
	<tr>
		<td>ID</td><td>Агент</td><td>Дата начала</td><td>Дата последней записи</td>
		{if !$hide_ip}<td>IP</td>{/if}
		{if !$hide_framed_ip}<td>IP(ppp)</td>{/if}
		{if !$hide_user_name}<td>Логин</td>{/if}
		<td>MAC</td><td>Трафик</td><td>NAS</td><td>Тип сессии</td>
	</tr>
	</thead>
	<tbody>
	{foreach $service_inet_session as $s}
		<tr>
			<td>{$s.id}</td>
			<td>{$agent[$s.agent_id].name}</td>
			<td>{$s.start_time|date_format:$i18n.date_format.datetime_sec}</td>
			<td>{$s.stop_time|date_format:$i18n.date_format.datetime_sec}</td>
			{$clink=0}
			{if !$hide_ip}{if $clink==0 && $s.ip != '' && $s.ip != '0.0.0.0'}{$clink=1}{/if}<td>
			{if $clink!=1 || $s.customer_id==''}{$s.ip}{else}
			<a class="select_result" customer_id="{$s.customer_id}">{$s.ip}</a>
			{/if}</td>{/if}
			{if !$hide_framed_ip}{if $clink==0 && $s.framed_ip != '' && $s.framed_ip != '0.0.0.0'}{$clink=2}{/if}<td>
			{if $clink!=2 || $s.customer_id==''}{$s.framed_ip}{else}
			<a class="select_result" customer_id="{$s.customer_id}">{$s.framed_ip}</a>
			{/if}</td>{/if}
			{if !$hide_user_name}{if $clink==0 && $s.user_name != ''}{$clink=3}{/if}<td>
			{if $clink!=3 || $s.customer_id==''}{$s.user_name}{else}
			<a class="select_result" customer_id="{$s.customer_id}">{$s.user_name}</a>
			{/if}</td>{/if}
			<td>{$s.mac}</td>
			<td>
				{if !empty($s.traffic) }
					{foreach $s.traffic as $t}
					{$service_inet_traffic_class[$t.traffic_class_id].name}: {$t.traffic_bytes} байт{if !$t@last}, {/if}
					{/foreach}
				{/if}
			</td>
			<td>{$s.nas_ip}</td>
			<td>{if $s.account_params_id}{if $s.block}Блокировка{else}Интернет{/if}{else}Гостевая{/if}
				{if $s.agent_id == 1} {* AGENT_RADIUS *}
				<i session_id="{$s.id}" class="fa fa-times-circle pull-right inet_session_close"></i>
				{/if}
			</td>
		</tr>
	{/foreach}
	</tbody>
</table>





<div class="row">
	<div class="col-sm-3" style="margin-top:20px;">
			<label class="control-label" style="margin-right:20px;">
				Найдено открытых сессий: <b>{$total.count-0}</b>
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

