{include file="service_inet/service_params/i18n.tpl"}
{include file="common/i18n/i18n.tpl"}
<div name="service_turbo_service_params" ctl="service_turbo_service_params">

	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Альтернативные ограничения скорости</div>
		</div>
	</div>

	{if $service_turbo_limit}
	<div class="row">
		<div class="col-xs-12">
			<table class="table table-frame">
				<thead>
				<tr>
					<td>Значение ограничения</td><td>Класс трафика</td><td>Условие включения</td><td>Условие выключения</td><td>Приоритет</td><td></td>
				</tr>
				</thead>
				<tbody name="service_turbo_limit_table">
				{foreach $service_turbo_limit as $limit}	
				<tr>
				<td>
					{call name=print_limit_value value=$limit.rate_limit.value limit_type_id=1}
				</td>
				<td>
					{foreach $limit.rate_limit.traffic_class as $tc}
						{$service_inet_traffic_class[$tc.id].name}
						{if !$tc@last}<br>{/if}
					{/foreach}
				</td>
				<td>{$on_condition[$limit.on_condition].name}
					{if $limit.on_condition == 2}
						({($limit.condition_limit.on_condition_time/3600)|string_format:'%02d'}:{($limit.condition_limit.on_condition_time%3600/60)|string_format:'%02d'})
					{else if $limit.on_condition == 3}
						{call name=print_traffic traffic=$limit.condition_limit.value}						
						<br>{foreach $limit.condition_limit.traffic_class as $tc}
						{$service_inet_traffic_class[$tc.id].name}{if !$tc@last}, {/if}
						{/foreach}
						{if $limit.condition_limit.traffic_class|@count > 1}
						<br>{$service_inet_traffic_join[$limit.condition_limit.traffic_join].name}
						{/if}
					{else if $limit.on_condition == 4}
						{foreach $pricelist as $id => $p}
							{if $limit.condition_limit.on_condition_pricelist == $p.id}<br>&laquo;{$p.name}&raquo;{/if}
						{/foreach}
					{/if}
				</td>
				<td>{$off_condition[$limit.off_condition].name}
					{if $limit.off_condition == 2}
						({($limit.condition_limit.off_condition_time/3600)|string_format:'%02d'}:{($limit.condition_limit.off_condition_time%3600/60)|string_format:'%02d'})
					{else if $limit.off_condition == 3}
						{call name=print_traffic traffic=$limit.condition_limit.value}						
						<br>{foreach $limit.condition_limit.traffic_class as $tc}
						{$service_inet_traffic_class[$tc.id].name}{if !$tc@last}, {/if}
						{/foreach}
						{if $limit.condition_limit.traffic_class|@count > 1}
						<br>{$service_inet_traffic_join[$limit.condition_limit.traffic_join].name}
						{/if}
					{/if}
				</td>
				<td>
					{$limit.rate_limit.priority}
				</td>
				<td><a name="edit_limit" rate_limit_id="{$limit.rate_limit_id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
				</tr>
				{/foreach}
				</tbody>
			</table>
		</div>
	</div>
	{/if}

	<div class="row">
		<div class="col-xs-12">
			<a name="add_limit" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить альтернативное ограничение скорости</a>
		</div>
	</div>


</div>