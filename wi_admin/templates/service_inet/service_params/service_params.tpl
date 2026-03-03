{include file="service_inet/service_params/i18n.tpl"}
<div name="service_inet_service_params" ctl="service_inet_service_params">
	
	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Список ограничений</div>
		</div>
	</div>

	{if $service_inet_limit}
	<div class="row">
		<div class="col-xs-12">
			<table class="table table-frame">
				<thead>
				<tr>
					<td>Тип ограничения</td><td>Значение ограничения</td><td>Класс трафика</td><td>Действие при превышении</td><td></td>
				</tr>
				</thead>
				<tbody name="service_inet_limit_table">
				{foreach $service_inet_limit as $limit}	
					{assign var=overlimit_action value=$service_inet_overlimit_action[$limit.overlimit_action_id] }
				<tr>
				<td>{$service_inet_limit_type[$limit.limit_type_id].name}</td>
				<td>
					{call name=print_limit_value value=$limit.value limit_type_id=$limit.limit_type_id}
					{if $limit.limit_type_id != 1}
						{if $limit.traffic_class|@count > 1}
							({$service_inet_traffic_join[$limit.traffic_join].name})
						{/if}
					{/if}
				</td>
				<td>
					{foreach $limit.traffic_class as $tc}
						{$service_inet_traffic_class[$tc.id].name}
						{if !$tc@last}<br>{/if}
					{/foreach}
				</td>
				<td>{$overlimit_action.name}{if $overlimit_action.param_name}<br>({$overlimit_action.param_name} {$limit.overlimit_param} {$currency[$service.currency].sign}){/if}</td>
				<td><a name="edit_limit" limit_id="{$limit.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
				</tr>
				{/foreach}
				</tbody>
			</table>
		</div>
	</div>
	{/if}	
	<div class="row">
		<div class="col-xs-12">
			<a name="add_limit" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить ограничение</a>
		</div>
	</div>

</div>