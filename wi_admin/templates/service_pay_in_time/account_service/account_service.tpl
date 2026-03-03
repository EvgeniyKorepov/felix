{include file="service_inet/service_params/i18n.tpl"}

<div name="account_service_frame" ctl="service_pay_in_time_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >
	
    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_pay_in_time_data]">Данные подключенной услуги</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_pay_in_time_data">		
	        <div class="row form-inner">
				<div class="col-sm-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Класс трафика</td>
								<td>Базовая скорость</td>
								<td>Шаг увеличения</td>
								<td>Своевременных платежей</td>
								<td>Действующее значение</td>
								<td>Максимальное значение</td>
							</tr>
						</thead>
						<tbody>
							{foreach $account_service_info as $a}
							<tr>
								<td>
									{foreach $a.traffic_class as $tc}
										{$service_inet_traffic_class[$tc].name}{if !$tc@last}, {/if}
									{/foreach}
								</td>
								<td>{call name=print_limit_value value=$a.original_rate_limit limit_type_id=1}</td>
								<td>+{call name=print_limit_value value=$a.rate_value_delta limit_type_id=1}</td>
								<td>{$a.period_count}</td>
								<td style="background-color: #ebfbd9;">{call name=print_limit_value value=$a.modified_rate_limit limit_type_id=1}</td>
								<td>{call name=print_limit_value value=$a.rate_value_max limit_type_id=1}</td>
							</tr>
							{/foreach}
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>