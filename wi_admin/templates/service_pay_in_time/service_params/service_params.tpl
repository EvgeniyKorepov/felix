{include file="service_inet/service_params/i18n.tpl"}
{$service_params= $service_pay_in_time_params}
<div name="service_pay_in_time_service_params" ctl="service_pay_in_time_service_params">


	<div class="row">
		<div class="col-sm-12">
			<div class="catalog-section-header">Модификаторы ограничения скорости</div>
		</div>
	</div>

	{*if $rate_limit*}
	<div class="row">
		<div class="col-xs-12">
			<table class="table table-frame">
				<thead>
				<tr>
					<td>Шаг увеличения скорости</td><td>Максимальное значение скорости</td><td>Класс трафика</td><td>Максимальная задержка платежа</td><td>Приоритет</td><td></td>
				</tr>
				</thead>
				<tbody name="rate_limit_table">
				{foreach $rate_limit as $limit}	
				<tr>
					<td>{call name=print_transfer_rate rate=$limit.value_delta}</td>
					<td>{call name=print_transfer_rate rate=$limit.value_max}</td>
					<td>
					{foreach $limit.traffic_class_id as $id}
						{$service_inet_traffic_class[$id].name}
						{if !$id@last}<br>{/if}
					{/foreach}
					</td>
					<td>{call name=print_time time=$limit.max_payment_delay}</td>
					<td>{$limit.priority}</td>
					<td><a name="edit_limit" limit_id="{$limit.id}" class="pull-right"><i class="fa fa-pencil-square-o"></i></a></td>
				</tr>
				{/foreach}
				</tbody>
			</table>
		</div>
	</div>
	{*/if*}

	<div class="row">
		<div class="col-xs-12">
			<a name="add_limit" class="btn-link"><i class="fa fa-plus fa-green"></i>Добавить модификатор ограничения скорости</a>
		</div>
	</div>

</div>