
<div name="account_service_frame" ctl="service_smotreshka_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера LifeStream</a></li>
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
								<td>{$account.username}</td>
							</tr>
							<tr>
								<td>Email</td>
								<td>{$account.email}</td>
							</tr>
							<tr>
								<td>LifeStream ID</td>
								<td>{$account.id}</td>
							</tr>
							<tr>
								<td>Дата регистрации</td>
								<td>{$account.created}</td>
							</tr>
							<tr>
								<td>Дата изменения</td>
								<td>{$account.updated}</td>
							</tr>
							{else}
							<tr>
								<td><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Ошибка: {$error.error}</td>
							</tr>
							{/if}
						</tbody>
						{if $smotreshka_config[$smotreshka_config_id].name != ''}
						<thead>
							<tr>
								<td colspan="2">Подключение к серверу Lifestream</td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>Название</td>
								<td>{$smotreshka_config[$smotreshka_config_id].name|escape}</td>
							</tr>
						</tbody>
						{/if}						

					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Активные подписки</td><td style="width: 1px">ID</td>
							</tr>
						</thead>
						<tbody>
							{if $subscriptions}
							{foreach $subscriptions as $s}
							<tr>
								<td><i class="fa fa-circle status-active" style="margin-right:10px;"></i>{$s.name}</td>
								<td>{$s.id}</td>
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
				{if $resync.resync_error}
				<div class="col-md-6 col-xs-12">
					<div class="error_background" style="border: 1px solid #ccc; padding: 10px">
					<p><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Ошибка синхронизации с сервером LifeStream</p>
					<p>Ответ сервера:</p><pre class="error_background_accent">{$resync.resync_errstr}</pre>
					<p>Дата синхронизации:
						{$resync.resync_date|date_format:$i18n.date_format.date}&nbsp;<sup>{$resync.resync_date|date_format:$i18n.date_format.time_sec}</sup>
						</p>
					</div>
					<a name="resync" class="btn btn-link" style="padding-top:20px; padding-left:0px"><i class="fa fa-refresh fa-green"></i>Выполнить повторную синхронизацию</a>					
				</div>
				{/if}
			</div>
		</div>


	</div>

</div>