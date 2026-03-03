
<div name="account_service_frame" ctl="service_24htv_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера 24часаТВ</a></li>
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
							{if $user}
							<tr>
								<td style="width: 200px;">ID</td>
								<td>{$user.id}</td>
							</tr>
							<tr>
								<td>Логин</td>
								<td>{$user.username}</td>
							</tr>
							<tr>
								<td>Телефон</td>
								<td>{$user.phone}</td>
							</tr>
							<tr>
								<td>Пользователь</td>
								<td>{$user.first_name} {$user.last_name}</td>
							</tr>
							<tr>
								<td>Лимит устройств</td>
								<td>{$user.device_limit}</td>
							</tr>
							<tr>
								<td>Аккаунт активен</td>
								<td>{if $user.is_active}Да{else}Нет{/if}</td>
							</tr>
							<tr>
								<td>Гостевой аккаунт</td>
								<td>{if $user.is_guest}Да{else}Нет{/if}</td>
							</tr>
							<tr>
								<td>Аккаунт валидирован</td>
								<td>{if $user.is_validated}Да{else}Нет{/if}</td>
							</tr>
							<tr>
								<td>Разрешен вход не из сети провайдера</td>
								<td>{if $user.is_provider_free}Да{else}Нет{/if}</td>
							</tr>

							{else}
							<tr>
								<td><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Ошибка: {$error.error.message}</td>
							</tr>
							{/if}
						</tbody>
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
								<td><i class="fa fa-circle status-active" style="margin-right:10px;"></i>
{$s.packet.id} - {$s.packet.name} ( {date("d.m.Y",strtotime($s.start_at))} <sup>{date("H:i",strtotime($s.start_at))}</sup> - {date("d.m.Y",strtotime($s.end_at))} <sup>{date("H:i",strtotime($s.end_at))}</sup> )
								</td>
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
			</div>
		</div>


	</div>

</div>