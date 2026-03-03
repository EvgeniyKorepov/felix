{include file="service_inet/service_params/i18n.tpl"}
{include file="common/i18n/i18n.tpl"}

<div name="account_service_frame" ctl="service_turbo_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >
	
    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_turbo_data]">Альтернативные ограничения скорости</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_turbo_data">		
	        <div class="row form-inner">
				<div class="col-sm-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Значение ограничения</td>
								<td>Класс трафика</td>
								<td>Условие включения</td>
								<td>Условие выключения</td>
								<td>Приоритет</td>
								<td>Статус</td>
							</tr>
						</thead>
						<tbody>
							{foreach $account_service_info as $limit}							
							<tr>
							<td>
								{call name=print_limit_value value=$limit.rate_limit.value limit_type_id=1}
							</td>
							<td>{$tc_=[]}
								{foreach $limit.rate_limit.traffic_class as $tc}
									{if $tc_[$tc.id] == 1}{continue}{/if}
									{$service_inet_traffic_class[$tc.id].name}
									{$tc_[$tc.id] = 1}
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
									<br><br>
									<b>
										{if $limit.value>0}Текущее значение трафика: {call name=print_rounded_traffic traffic=$limit.value}
										{else}Лимит трафика достигнут{/if}
									</b>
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
									<br><br>
									<b>
										{if $limit.value>0}Текущий остаток трафика: {call name=print_rounded_traffic traffic=$limit.value}
										{else}Трафик израсходован{/if}
									</b>
								{/if}
							</td>
							<td>
								{$limit.rate_limit.priority}
							</td>
							<td>
								{if $limit.active}
								<i class="fa fa-circle limit-active"></i>Активно</td>
								{else}
								<i class="fa fa-circle limit-not-active"></i>НЕ активно</td>
								{/if}
							</tr>
							{/foreach}
						</tbody>
					</table>
				</div>
			</div>
		</div>
	</div>

</div>