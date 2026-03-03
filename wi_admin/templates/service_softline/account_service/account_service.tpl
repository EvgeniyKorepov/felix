
<div name="account_service_frame" ctl="service_softline_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_subscription_data]">Список подписок (данные с сервера Softline)</a></li>
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_registration_data]">Данные регистрации</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_subscription_data">		
	        <div class="row form-inner">
				<div class="col-md-12 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td style="width: 100px">Статус</td><td>Название продукта</td><td>Код продукта</td><td style="width: 1px">ID&nbsp;подписки</td>
							</tr>
						</thead>
						<tbody>
							{if $subscriptions}
							{foreach $subscriptions as $s}
							<tr>
								<td><nobr><i class="fa fa-circle {if $s.status == 'active'}status-active{else}status-inactive{/if}" style="margin-right:10px;"></i>
									{$s.status}
								</nobr></td>
								<td>{$s.productName}<a product_code="{$s.productCode}"><i class="fa fa-info-circle" style="margin-left:20px;"></i></a></td>								
								<td>{$s.productCode}</td>
								<td>{$s.subscriptionId}</td>
							</tr>
							{/foreach}
							{else}
							<tr>
								<td colspan="2"><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Нет подписок</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
			</div>
		</div>

		
		  <div class="tab-pane" name="tab_registration_data">		
	        <div class="row form-inner">
				<div class="col-md-12 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td style="width: 300px">Тип</td><td>Значение</td><td style="width: 200px">Код продукта</td>
							</tr>
						</thead>
						<tbody>
							{if $account_params}
							{foreach $account_params as $ap}
							<tr>
								<td>{if $ap.name == 'phone'}Номер телефона{else if $ap.name == 'email'}Email{else}{$ap.name}{/if}</td>
								<td>{$ap.value}</td>
								<td>{$ap.product_code}</td>
							</tr>
							{/foreach}
							{/if}
						</tbody>
					</table>
				</div>
			</div>
		</div>

	</div>

</div>