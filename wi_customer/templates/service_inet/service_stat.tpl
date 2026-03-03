{extends file='bl_customer_portal/service_stat.tpl'}

{block name="service_stat"}
{include file='common/i18n/i18n.tpl'}
{include file="service_inet/i18n.tpl"}

{function name=print_duration}
	{$hour= $duration/3600}
	{if $hour >= 1}
		{$hour|floor} ч&nbsp;&nbsp; 
	{/if}
	{$min= ($duration%3600)/60}
	{if $min >= 1}
		{$min|floor} мин&nbsp;&nbsp; 
	{/if}
	{if $hour < 1 && $min < 1}
		{$duration} сек
	{/if}
{/function}

	<h2>Трафик по месяцам</h2>
	<table class="table table-hover">
		<thead>
			<tr>
				<th style="width:20%">Месяц</th>
				<th style="width:60%">Трафик</th>
				<th style="width:20%">Длительность сессий</th>
			</tr>
		</thead>
		{foreach $service_inet_month as $m}
		<tr>
			<td class="capitalize_first_letter">{call name=date_month date=$m.date} {$m.date|date_format:$i18n.date_format.year}</td>
			<td>
				{if !empty($m.traffic) }
					{foreach $m.traffic as $t}
					{if $t.traffic_class_id != -1}
						{$service_inet_traffic_class[$t.traffic_class_id].name}: {call name=print_rounded_traffic traffic=$t.traffic_bytes rounding=2}{if !$t@last}, {/if}
					{/if}
					{/foreach}
				{/if}
			</td>
			<td>
				{if !empty($m.traffic) }
					{foreach $m.traffic as $t}
					{if $t.traffic_class_id == -1}
						{call name=print_duration duration=$t.traffic_bytes}
					{/if}
					{/foreach}
				{/if}
			</td>
		</tr>
		{/foreach}
		<tfoot>
			<tr></tr>
		</tfoot>
	</table>

	<h2>Трафик по дням</h2>

	<table class="table table-hover">
		<thead>
			<tr>
				<th style="width:20%">Дата</th>
				<th style="width:60%">Трафик</th>
				<th style="width:20%">Длительность сессий</th>
			</tr>
		</thead>
		{foreach $service_inet_day as $d}
		<tr>
			<td>{$d.date|date_format:$i18n.date_format.date}</td>
			<td>
				{if !empty($d.traffic) }
					{foreach $d.traffic as $t}
					{if $t.traffic_class_id != -1}
						{$service_inet_traffic_class[$t.traffic_class_id].name}: {call name=print_rounded_traffic traffic=$t.traffic_bytes rounding=2}{if !$t@last}, {/if}
					{/if}
					{/foreach}
				{/if}
			</td>
			<td>
				{if !empty($d.traffic) }
					{foreach $d.traffic as $t}
					{if $t.traffic_class_id == -1}
						{call name=print_duration duration=$t.traffic_bytes}
					{/if}
					{/foreach}
				{/if}
			</td>
		</tr>
		{/foreach}
		<tfoot>
			<tr></tr>
		</tfoot>
	</table>

	<h2>Последние сессии</h2>

	<table class="table table-hover">
		<thead>
			<tr>
				<th style="width:20%">Дата начала</th>
				<th>Дата окончания</th>
				<th>Трафик</th>
				<th>Статус</th>
			</tr>
		</thead>
		{foreach $service_inet_session as $s}
		<tr>
			<td>{$s.start_time|date_format:$i18n.date_format.datetime_sec}</td>
			<td>{$s.stop_time|date_format:$i18n.date_format.datetime_sec}</td>
			<td>
				{if !empty($s.traffic) }
					{foreach $s.traffic as $t}
					{$service_inet_traffic_class[$t.traffic_class_id].name}: {call name=print_rounded_traffic traffic=$t.traffic_bytes rounding=2}{if !$t@last}, {/if}
					{/foreach}
				{/if}
			</td>
			<td>{if $s.status == 1}
					{if $s.block == 0}
						<i class="fas fa-play" style="color:#aaa; font-size:0.8rem"></i>
					{else}
						<i class="fas fa-stop" style="color:#aaa; font-size:0.8rem"></i>
					{/if}
				{else}
					<i class="fas fa-stop" style="color:#aaa; font-size:0.8rem"></i>
				{/if}
			</td>
		</tr>
		{/foreach}
		<tfoot>
			<tr></tr>
		</tfoot>
	</table>

{/block}