{include file="service_inet/service_params/i18n.tpl"}

<div name="account_service_frame" ctl="service_inet_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_limits]">Ограничения передачи данных</a></li>
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_sessions]">Список последних сессий</a></li>
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_stat_day]">Трафик по дням</a></li>
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_stat_month]">Трафик по месяцам</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">


        <div class="tab-pane" name="tab_limits">		
	        <div class="row form-inner">
				<table class="table table-frame">
					<thead>
					<tr>
						<td>Услуга</td><td>Тип ограничения</td><td>Значение ограничения</td><td>Класс трафика</td><td>Действие при превышении</td><td>Приоритет</td>
					</tr>
					</thead>
					<tbody name="service_inet_limit_table">
					{foreach $service_inet_account_limit as $al}
						{if $al.service.id != $service_id && $al.limit.limit_type_id != 1}{continue}{/if}
						{$overlimit_action= $service_inet_overlimit_action[$al.limit.overlimit_action_id] }
					<tr {if !$al.active}style="color:#999;"{/if} active="{$al.active}" >
					<td>{$al.service.name}</td>
					<td>{$service_inet_limit_type[$al.limit.limit_type_id].name}</td>
					<td>
						{$value=$al.limit.value}{if $al.limit.limit_type_id == 1}{$value=$al.value}{/if}
						{call name=print_limit_value value=$value limit_type_id=$al.limit.limit_type_id}
						{if $al.limit.limit_type_id != 1}
							(
							{if $al.value >= 0}
							остаток: {call name=print_limit_value value=$al.value limit_type_id=$al.limit.limit_type_id}
							{else}
							перерасход: {call name=print_limit_value value=-$al.value limit_type_id=$al.limit.limit_type_id}
							{/if}
							)
							{if $al.traffic_class|@count > 1}
								<br>({$service_inet_traffic_join[$al.limit.traffic_join].name})
							{/if}
						{/if}

					</td>
					<td>
						{foreach $al.traffic_class as $tc}
							{$service_inet_traffic_class[$tc.id].name}
							{if !$tc@last}<br>{/if}
						{/foreach}
					</td>
					<td>{$overlimit_action.name}{if $overlimit_action.param_name}<br>({$overlimit_action.param_name} {$al.limit.overlimit_param} {$currency[$service.currency].sign}){/if}</td>
					<td>{$al.limit.priority}</td>
					</tr>
					{/foreach}
					</tbody>
				</table>
				{*<div class="checkbox">
					<label><input type="checkbox" name="hide_inactive_limits" value="1" checked="checked" />
					Отображать только действующие ограничения
					</label>
				</div>*}
	
			</div>
		</div>
        
        <div class="tab-pane" name="tab_sessions">		
	        <div class="row form-inner">
				<table class="table table-frame">
					<thead>
					<tr>
						<td>ID</td><td>Дата начала</td><td>Дата окончания</td>
						{if !$hide_ip}<td>IP</td>{/if}
						{if !$hide_framed_ip}<td>Framed IP</td>{/if}
						{if !$hide_user_name}<td>Логин</td>{/if}
						<td>MAC</td><td>Трафик</td><td>Статус</td>
					</tr>
					</thead>
					{foreach $service_inet_session as $s}
					<tr>
						<td>{$s.id}</td>
						<td>{$s.start_time|date_format:$i18n.date_format.datetime_sec}</td>
						<td>{$s.stop_time|date_format:$i18n.date_format.datetime_sec}</td>
						{if !$hide_ip}<td>{$s.ip}</td>{/if}
						{if !$hide_framed_ip}<td>{$s.framed_ip}</td>{/if}
						{if !$hide_user_name}<td>{$s.user_name}</td>{/if}
						<td>{$s.mac}</td>
						<td>
							{if !empty($s.traffic) }
								{foreach $s.traffic as $t}
								{$service_inet_traffic_class[$t.traffic_class_id].name}: {if $s.status == 1}{$t.traffic_bytes} байт{else}{call name=print_rounded_traffic traffic=$t.traffic_bytes rounding=2}{/if}{if !$t@last}, {/if}
								{/foreach}
							{/if}
						</td>
						<td>{if $s.status == 1}
								{if $s.block == 0}
									<span class="glyphicon glyphicon-play status-active"></span>
								{else}
									<span class="glyphicon glyphicon-play status-inactive"></span>
								{/if}
							{else}
							<span class="glyphicon glyphicon-stop status-inactive"></span>
							{/if}
							{if $s.agent_id == 1 && $s.status == 1} {* AGENT_RADIUS *}
							<i session_id="{$s.id}" class="fa fa-times-circle pull-right inet_session_close"
							   confirm="Закрыть выбранную сессию ?"
							   ></i>
							{/if}
						</td>
					</tr>
					{/foreach}
				</table>
			</div>
		</div>

        <div class="tab-pane" name="tab_stat_day">		
	        <div class="row form-inner">
				<table class="table table-frame">
					<thead>
					<tr>
						<td>Дата</td><td>Трафик</td><td>Длительность сессий</td>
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
				</table>
			</div>
		</div>

        <div class="tab-pane" name="tab_stat_month">		
	        <div class="row form-inner">
				<table class="table table-frame">
					<thead>
					<tr>
						<td>Месяц</td><td>Трафик</td><td>Длительность сессий</td>
					</tr>
					</thead>
					{foreach $service_inet_month as $m}
					<tr>
						<td>{$m.date|date_format:$i18n.date_format.month_year}</td>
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
				</table>
			</div>
		</div>


	</div>

</div>