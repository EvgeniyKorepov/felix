
<div name="account_service_frame" ctl="service_moovi_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера MOOVI</a></li>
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
						
						{$mu=$moovi_user}
						{if $mu}
						<tbody>
							<tr>
								<td style="width: 250px;">ID пользователя</td>
								<td>{$mu.id}</td>
							</tr>
							<tr>
								<td>Статус</td>
								<td>
									{if $mu.status == 'active' || $mu.status == ''}<i class="fa fa-circle account-block-0"></i>Активен
									{else if $mu.status == 'paused'}<i class="fa fa-circle account-block-4"></i>Приостановлен
									{else if $mu.status == 'blocked'}<i class="fa fa-circle account-block-1"></i>Заблокирован за неуплату
									{/if}
								</td>
							</tr>
						</tbody>
						
						{if $mu.accounts}
						<thead>
							<tr>
								<td colspan="2">Учетные записи</td>
							</tr>
						</thead>
						{foreach $mu.accounts as $a}
						<tbody>
							<tr>
								<td style="width: 250px;">ID учетной записи</td>
								<td>{$a.id}</td>
							</tr>
							<tr>
								<td>Логин</td>
								<td><i class="fa fa-circle {if $a.activity == 1}account-block-0{else}account-block-4{/if}"></i>{$a.login|escape}</td>
							</tr>
							<tr>
								<td>Максимальное число устройств</td>
								<td>{$a.count}</td>
							</tr>
						</tbody>
						{if $a.uids}
						<thead>
							<tr>
								<td colspan="2">Зарегистрированные идентификаторы</td>
							</tr>
						</thead>
						<tbody>
							{foreach $a.uids as $u}
							<tr>
								<td colspan="2">{if $u.ip_address != ''}IP: <b>{$u.ip_address}</b>, {/if}{if $u.smart_id != ''}Smart ID: <b>{$u.smart_id|escape}</b>{/if}</td>
							</tr>
							{/foreach}
						</tbody>
						{/if}
						{/foreach}
						{/if}
						
						
						{if $moovi_config[$moovi_config_id].name != ''}
						<thead>
							<tr>
								<td colspan="2">Подключение к серверу MOOVI</td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>Название</td>
								<td>{$moovi_config[$moovi_config_id].name|escape}</td>
							</tr>
						</tbody>
						{/if}						
						
						{else}
						<tbody>
							<tr>
								<td><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Ошибка: {$error.error}</td>
							</tr>
						</tbody>
						{/if}

					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td>Подключенные тарифы</td>
								<td tyle="width: 120px">Статус</td>
								<td tyle="width: 120px">Тип</td>
								<td style="width: 1px">ID</td>
							</tr>
						</thead>
						<tbody>
							{if $mu.tariffs}
							{foreach $mu.tariffs as $id}
							{foreach $tariff as $t}
							{if $id == $t.id}
							<tr>
								<td><i class="fa fa-circle status-active" style="margin-right:10px;"></i>{$t.name}</td>
								<td>{if $t.status_id == 1}действующий{else if $t.status_id == 2}архивный{/if}</td>
								<td>{$t.type}</td>
								<td>{$t.id}</td>
							</tr>
							{/if}
							{/foreach}
							{/foreach}
							{else}
							<tr>
								<td colspan="2"><i class="fa fa-exclamation-triangle" style="margin-right:10px;color: red;"></i>Нет активных подписок</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>
				<div class="col-md-6 col-xs-12">
					<table class="table table-frame">
						<thead>
							<tr>
								<td colspan="2">Устройства</td><td style="width: 80px;">ID</td>
							</tr>
						</thead>
						<tbody>
							{if $mu.devices}
							{foreach $mu.devices as $d}
							<tr>
								<td style="width: 1px"><i class="fa fa-television"></i></td><td>Тип: <b>{$d.type}</b><br>
								MAC: {$d.mac_address}<br>
								Статус: 
								{if $d.status == 1}<i class="fa fa-circle status-active" style="margin-right:10px;"></i> активен
								{else if $d.status == 0}<i class="fa fa-circle status-inactive" style="margin-right:10px;"></i> неактивен
								{/if}
								</td>
								<td>{$d.id}</td>
							</tr>
							{/foreach}
							{else}
							<tr>
								<td><i class="fa fa-info-circle" style="margin-right:10px;color: #006dcf;"></i>Нет зарегистрированных устройств</td>
							</tr>
							{/if}
						</tbody>
					</table>
				</div>

			</div>
		</div>


	</div>

</div>