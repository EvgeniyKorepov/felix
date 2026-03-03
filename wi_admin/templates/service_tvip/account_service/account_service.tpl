
<div name="account_service_frame" ctl="service_tvip_account_service" id="{$win_id}">

	<input type="hidden" name="account_id" value="{$account_id}" >
	<input type="hidden" name="service_id" value="{$service_id}" >

    <ul name="account_service_tablist" class="nav nav-tabs">
        <li><a data-toggle="tab" data-target="#{$win_id} [name=tab_lifestream_data]">Данные с сервера TVIP</a></li>
		<li name="refresh_service_info" class="pull-right"><a class="btn btn-link"><i class="fa fa-refresh fa-green"></i>Обновить</a></li>
    </ul>

    <div class="tab-content">
        <div class="tab-pane" name="tab_lifestream_data">		
	        <div class="row form-inner">
				<div class="col-md-6 col-sm-12">
					<table class="table table-frame table-info">
						
					{if $tvip_account}
						{$a=$tvip_account}
						<thead>
							<tr>
								<td colspan="2">Учетная запись</td>
							</tr>
						</thead>
						
						<tbody>
							<tr>
								<td style="width: 250px;">ID</td>
								<td>{$a.id}</td>
							</tr>
							<tr>
								<td>Логин</td>
								<td><i class="fa fa-circle {if $a.enabled}account-block-0{else}account-block-4{/if}"></i>{$a.login|escape}</td>
							</tr>
							<tr>
								<td>Создана</td>
								<td>{$a.created|date_format:$i18n.date_format.date}
									<sup>{$a.created|date_format:$i18n.date_format.time}</sup>
								</td>
							</tr>
							<tr>
								<td>Последнее изменение</td>
								<td>{$a.updated|date_format:$i18n.date_format.date}
									<sup>{$a.updated|date_format:$i18n.date_format.time}</sup>
								</td>
							</tr>
							<tr>
								<td>Последний вход</td>
								<td>{$a.last_online|date_format:$i18n.date_format.date}
									<sup>{$a.last_online|date_format:$i18n.date_format.time}</sup>
								</td>
							</tr>
							<tr>
								<td>Максимальное число устройств</td>
								<td>{if $a.devices_per_account_limit}{$a.devices_per_account_limit}{else}не задано{/if}</td>
							</tr>
						</tbody>
						
					
						
						{if $tvip_config[$tvip_config_id].name != ''}
						<thead>
							<tr>
								<td colspan="2">Подключение к серверу TVIP</td>
							</tr>
						</thead>
						<tbody>
							<tr>
								<td>Название</td>
								<td>{$tvip_config[$tvip_config_id].name|escape}</td>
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
								<td>Тариф</td>
								<td tyle="width: 120px">Дата начала</td>
								<td style="width: 1px">ID&nbsp;подписки</td>
							</tr>
						</thead>
						<tbody>
							{if $tvip_account_subscriptions && $tvip_account_subscriptions.data}
							{foreach $tvip_account_subscriptions.data as $s}
							{foreach $tariff as $t}
							{if $s.tarif == $t.id}
							<tr>
								<td><i class="fa fa-circle {if $t.enabled}status-active{else}status-inactive{/if}" style="margin-right:10px;"></i>{$t.name}</td>
								<td>{$s.start}</td>
								<td>{$s.id}</td>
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
							{if $tvip_devices && $tvip_devices.data}
							{foreach $tvip_devices.data as $d}
							<tr>
								<td style="width: 1px"><i class="fa fa-television"></i></td><td>Тип: <b>{$d.device_type}</b><br>
								{if $d.ipaddr}IP адрес: {$d.ipaddr}<br>{/if}
								{if $d.mac}MAC: {$d.mac}<br>{/if}
								Первый вход: {$d.first_online}<br>
								Последний вход: {$d.last_online}<br>
								Статус: 
								{if $d.ws_connected == 1}<i class="fa fa-circle status-active" style="margin-left:10px;"></i> активен
								{else if $d.ws_connected == 0}<i class="fa fa-circle status-inactive" style="margin-left:10px;"></i> неактивен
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