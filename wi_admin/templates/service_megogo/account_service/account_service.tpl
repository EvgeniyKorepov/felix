
<div name="account_service_frame" ctl="service_megogo_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера MEGOGO</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						<thead>
							<tr>
								<td colspan="2">Данные пользователя</td>
							</tr>
						</thead>
						<tbody>
							{if $account}
							<tr>
								<td style="width: 250px;">Логин</td>
								<td>{$account.email}</td>
							</tr>
							<tr>
								<td>UID</td>
								<td>{$account.uid}</td>
							</tr>
							{else}
							<tr>
								<td><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Ошибка: {$error.error}</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Активные подписки</td>
								<td tyle="width: 160px">Дата окончания</td>
								<td style="width: 1px">ID</td>
							</tr>
						</thead>
						<tbody>
							{if $subscriptions}
							{foreach $subscriptions.svod as $s}
							<tr>
								<td><i class="fa fa-circle status-active" style="margin-right:10px;"></i>{$s.serviceName}</td>
								<td>{$s.dateFinishString}</td>
								<td>{$s.serviceId}</td>
							</tr>
							{/foreach}
							{else}
							<tr>
								<td colspan="2"><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Нет активных подписок</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
			</div>
		</div>


	</div>

</div>