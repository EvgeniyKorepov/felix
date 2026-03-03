{extends file='bl_customer_portal/service_stat.tpl'}

{block name="service_stat"}
{include file='common/i18n/i18n.tpl'}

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
	<form name="fm_service_stat" action="" method="post">
		<input type="hidden" name="action_id" value="{$session->action_id}" >
		<input type="hidden" name="period_from" value="{$period[0].period_from}" >
		<input type="hidden" name="period_to" value="{$period[0].period_to}" >
	</form>


	<h2>Детализация списаний по телефонным соединениям
	<select name="service_stat_month" class="form-control" style="width: auto;display: inline-block;margin-left: 15px;float:right; margin-bottom:15px;">
		{foreach $period as $p}
		{call date_month date=$p.period_from assign=month_name}
		<option period_from="{$p.period_from}" period_to="{$p.period_to}" {if $p.period_from == $period_from}selected{/if}>{$month_name|capitalize} {$p.period_from|date_format:$i18n.date_format.year}</option>
		{/foreach}
	</select>
	</h2>
	<table class="table table-hover">
		<thead>
			<tr>
				<th style="width:15%">Дата соединения</th>
				<th style="width:15%">Вызывающий абонент</th>
				<th style="width:15%">Вызываемый абонент</th>
				<th style="width:35%">Направление</th>
				<th style="width:10%">Длительность</th>
				<th style="width:10%">Стоимость</th>
			</tr>
		</thead>
		{if $service_phone_session}
		<tbody>
		{foreach $service_phone_session as $s}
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
				{call name=print_duration duration=$s.rounded_duration}
			</td>
			<td>
				{$s.sum|round:2} {$currency[$s.currency].sign}
			</td>
		</tr>
		{/foreach}
		</tbody>
		{/if}
		<tfoot>
			<tr></tr>
		</tfoot>
	</table>

{/block}

{block name=script}
		<script src="/templates/service_phone/service_stat.js"></script>
{/block}
